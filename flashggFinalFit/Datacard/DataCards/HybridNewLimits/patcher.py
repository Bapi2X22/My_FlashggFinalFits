import glob

OUTPUT_DEST = (
    "root://eosuser.cern.ch//eos/user/b/bbapi/"
    "flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/"
    "Datacard/DataCards/HybridNewLimits/"
)

for subfile in sorted(glob.glob("condor_HybridNew*.sub")):

    with open(subfile) as f:
        lines = f.readlines()

    new_lines = []

    for line in lines:
        s = line.strip()

        # Remove existing definitions
        if (
            s.startswith("should_transfer_files")
            or s.startswith("when_to_transfer_output")
            or s.startswith("output_destination")
            or s.startswith("+JobFlavour")
        ):
            continue

        # Insert before queue
        if s.startswith("queue"):
            new_lines.extend([
                "should_transfer_files = YES\n",
                "when_to_transfer_output = ON_EXIT\n",
                f"output_destination = {OUTPUT_DEST}\n",
                '+JobFlavour = "workday"\n',
                "\n",
            ])

        new_lines.append(line)

    with open(subfile, "w") as f:
        f.writelines(new_lines)

    print(f"Patched {subfile}")

print("Done.")
