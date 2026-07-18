import re
from collections import defaultdict

input_file = "Text_10GeV_up0p9/full_fTest_log_AllData_125_13TeV_M25.txt"

# ==========================================================
# Storage
# ==========================================================

ftest_data = defaultdict(dict)
gof_data = defaultdict(dict)

# ==========================================================
# Read file
# ==========================================================

with open(input_file, "r") as f:
    lines = f.readlines()

# ==========================================================
# Regex patterns
# ==========================================================

ftest_re = re.compile(
    r"\[DEBUG\]\s+"
    r"(Bernstein|Exponential|PowerLaw)\s+"
    r"(\d+)\s+"
    r"([-\d.eE+]+)\s+"
    r"([-\d.eE+]+)\s+"
    r"([-\d.eE+]+)\s+"
    r"\d+\s+"
    r"([-\d.eE+]+)"
)

gof_re = re.compile(
    r"fit chi2\s+([-\d.eE+]+)"
    r"\[DEBUG\]\s+Goodness of fit for .*?"
    r"_(bern|exp|pow)(\d+)"
    r"\s+is\s+[-\d.eE+]+"
    r"\s+\(asymptotic:\s+([-\d.eE+]+)\)"
    r"\s+with NDF = (\d+)"
)

# ==========================================================
# Parse file
# ==========================================================

for line in lines:

    # -------------------------
    # F-test lines
    # -------------------------
    m = ftest_re.search(line)

    if m:

        func = m.group(1)
        order = int(m.group(2))

        prev_nll = float(m.group(3))
        this_nll = float(m.group(4))
        delta_nll = float(m.group(5))
        prob = float(m.group(6))

        ftest_data[func][order] = {
            "prev_nll": prev_nll,
            "nll": this_nll,
            "delta_nll": delta_nll,
            "prob": prob,
        }

    # -------------------------
    # GOF lines
    # -------------------------
    m = gof_re.search(line)

    if m:

        chi2 = float(m.group(1))
        func_short = m.group(2)
        order = int(m.group(3))
        gof = float(m.group(4))
        ndf = int(m.group(5))

        func_map = {
            "bern": "Bernstein",
            "exp": "Exponential",
            "pow": "Power law",
        }

        func = func_map[func_short]

        gof_data[func][order] = {
            "chi2": chi2,
            "ndf": ndf,
            "gof": gof,
        }

# ==========================================================
# OUTPUT 1
# ==========================================================

print("=" * 70)
print("OUTPUT 1")
print("=" * 70)

for func in ["Bernstein", "Exponential", "PowerLaw"]:

    if func not in ftest_data:
        continue

    if func == "Bernstein":
        title = "Bernstein function"
    elif func == "Exponential":
        title = "Exponential function"
    else:
        title = "Power law function"

    print()
    print(f"Function class: {title}")

    for order in sorted(ftest_data[func]):

        d = ftest_data[func][order]

        print(f"NLL(order{order}): {d['nll']:.3f}")
        print(f"ΔNLL = {d['delta_nll']:.3f}")
        print(f"p = P(χ²(1)>ΔNLL) = {d['prob']:.3g}")
        print()

# ==========================================================
# OUTPUT 2
# ==========================================================

print()
print("=" * 70)
print("OUTPUT 2")
print("=" * 70)

for func in ["Exponential", "Bernstein", "Power law"]:

    if func not in gof_data:
        continue

    for order in sorted(gof_data[func]):

        d = gof_data[func][order]

        print(f"{func} {order}:")
        print(f"Chi2 in Observed = {d['chi2']:.3f}")
        print(f"NDF in Observed  = {d['ndf']}")
        print(f"gofProb          = {d['gof']:.3g}")
        print()

    print()
