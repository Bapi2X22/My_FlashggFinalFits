import re
import csv
import argparse
from collections import defaultdict
import pandas as pd

# ----------------------------------------------------------
# Regex patterns
# ----------------------------------------------------------

ftest_re = re.compile(
    r'\[DEBUG\]\s*(Bernstein|Exponential|PowerLaw)\s+(\d+)\s+'
    r'([-\deE+.]+)\s+([-\deE+.]+)\s+([-\deE+.]+)\s+\d+\s+([-\deE+.]+)'
)

gof_re = re.compile(
    r'fit chi2\s+([-\deE+.]+)\[DEBUG\] Goodness of fit for .*?_(bern|exp|pow)(\d+) '
    r'is .*?\(asymptotic:\s*([-\deE+.]+)\)\s+with NDF = (\d+)'
)

family_map = {
    "bern": "Bernstein",
    "exp": "Exponential",
    "pow": "PowerLaw"
}

# ----------------------------------------------------------
# Read log
# ----------------------------------------------------------

def parse_log(filename):

    rows = []
    current_prob = None

    with open(filename) as f:
        lines = f.readlines()

    # ------------------------------------------------------
    # Parse F-test information
    # ------------------------------------------------------

    for line in lines:

        if "F-test Prob" in line:
            m = re.search(r'==\s*([-\deE+.]+)', line)
            if m:
                current_prob = float(m.group(1))
            continue

        m = ftest_re.search(line)

        if not m:
            continue

        cls = m.group(1)
        order = int(m.group(2))

        prev_nll = float(m.group(3))
        this_nll = float(m.group(4))
        delta_nll = float(m.group(5))

        prob = None

        # First order model has no F-test probability
        if prev_nll != 0:
            prob = current_prob

        rows.append({
            "Class": cls,
            "Order": order,
            "PrevNLL": prev_nll,
            "ThisNLL": this_nll,
            "DeltaNLLChi2": delta_nll,
            "FTestProb": prob,
            "FitChi2": None,
            "NDF": None,
            "GOFProb": None,
        })

    # ------------------------------------------------------
    # Parse GOF information
    # ------------------------------------------------------

    for line in lines:

        m = gof_re.search(line)

        if not m:
            continue

        fit_chi2 = float(m.group(1))
        family = family_map[m.group(2)]
        order = int(m.group(3))
        gof_prob = float(m.group(4))
        ndf = int(m.group(5))

        for row in rows:

            if row["Class"] == family and row["Order"] == order:

                row["FitChi2"] = fit_chi2
                row["NDF"] = ndf
                row["GOFProb"] = gof_prob
                break

    return rows

# ----------------------------------------------------------
# Determine truth order
# ----------------------------------------------------------

def assign_truth_orders(rows):

    grouped = defaultdict(list)

    for row in rows:
        grouped[row["Class"]].append(row)

    truth_orders = {}

    for cls, models in grouped.items():

        models.sort(key=lambda x: x["Order"])

        truth_order = models[0]["Order"]

        for model in models[1:]:

            p = model["FTestProb"]

            if p is not None and p < 0.1:
                truth_order = model["Order"]
            else:
                break

        truth_orders[cls] = truth_order

    return truth_orders

# ----------------------------------------------------------
# Main
# ----------------------------------------------------------

def main():

    parser = argparse.ArgumentParser(
        description="Parse CMS F-test output and produce a CSV summary."
    )

    parser.add_argument(
        "input",
        help="Input F-test log file"
    )

    # parser.add_argument(
    #     "-o",
    #     "--output",
    #     default="ftest_summary.csv",
    #     help="Output CSV file"
    # )

    parser.add_argument(
        "-o",
        "--output",
        default="ftest_summary.xlsx",
        help="Output Excel file"
    )

    args = parser.parse_args()

    rows = parse_log(args.input)

    truth_orders = assign_truth_orders(rows)

    # ------------------------------------------------------
    # Determine envelope membership
    # Criterion:
    # truth order OR
    # (FTestProb < 0.1 and GOFProb > 0.05)
    # ------------------------------------------------------

    for row in rows:

        truth = (row["Order"] == truth_orders[row["Class"]])

        row["TruthOrder"] = truth

        in_env = False

        if truth:
            in_env = True

        elif (
            row["FTestProb"] is not None
            and row["GOFProb"] is not None
            and row["FTestProb"] < 0.1
            and row["GOFProb"] > 0.05
        ):
            in_env = True

        row["InEnvelope"] = in_env

    columns = [
        "Class",
        "Order",
        "PrevNLL",
        "ThisNLL",
        "DeltaNLLChi2",
        "FTestProb",
        "FitChi2",
        "NDF",
        "GOFProb",
        "TruthOrder",
        "InEnvelope"
    ]

    df = pd.DataFrame(rows)[columns]

    xlsx_name = args.output
    if not xlsx_name.endswith(".xlsx"):
        xlsx_name += ".xlsx"

    with pd.ExcelWriter(xlsx_name, engine="openpyxl") as writer:
        df.to_excel(writer, sheet_name="FTestSummary", index=False)

    print(f"[INFO] Wrote Excel file: {xlsx_name}")


if __name__ == "__main__":
    main()
