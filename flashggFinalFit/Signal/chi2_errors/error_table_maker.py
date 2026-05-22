import numpy as np
import csv
import argparse
import os

def load_npy(path):
    return np.load(path, allow_pickle=True).item()

def main(args):

    # Load inputs
    chi2_err = load_npy(args.chi2_errors)
    raw      = load_npy(args.raw_hist)
    scaled   = load_npy(args.scaled_hist)

    # Extract arrays
    bins_raw = raw["bin"]
    bins_scaled = scaled["bin"]

    # Sanity check: bins must match
    if not np.array_equal(bins_raw, bins_scaled):
        raise RuntimeError("Raw and scaled histogram bins do not match")

    eLo = chi2_err["eLo"]
    eHi = chi2_err["eHi"]

    if len(eLo) != len(bins_raw):
        raise RuntimeError("Chi2 error array length does not match histogram bins")

    # Output CSV
    # os.makedirs(os.path.dirname(args.output), exist_ok=True)
    outdir = os.path.dirname(args.output)
    if outdir:
        os.makedirs(outdir, exist_ok=True)

    with open(args.output, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow([
            "bin",
            "x_center",
            "eLo",
            "eHi",
            "raw_error",
            "scaled_error"
        ])

        for i in range(len(bins_raw)):
            writer.writerow([
                int(bins_raw[i]),
                raw["x"][i],
                eLo[i],
                eHi[i],
                raw["error"][i],
                scaled["error"][i]
            ])

    print(f"CSV written to: {args.output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Create CSV with bin-wise errors")
    parser.add_argument("--chi2-errors", required=True,
                        help="errors_XX.npy (contains eLo, eHi)")
    parser.add_argument("--raw-hist", required=True,
                        help="data_hist_raw.npy")
    parser.add_argument("--scaled-hist", required=True,
                        help="data_hist_scaled.npy")
    parser.add_argument("--output", default="bin_errors.csv",
                        help="Output CSV file")

    args = parser.parse_args()
    main(args)

