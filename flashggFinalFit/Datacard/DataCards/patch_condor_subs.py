import glob

# Change this to your EOS output directory
EOS_DEST = (
    "root://eosuser.cern.ch//eos/user/b/bbapi/"
    "flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Datacard/DataCards/"
)

for fname in glob.glob("condor_*.sub"):
    with open(fname) as f:
        lines = f.readlines()

    newlines = []

    inserted = False

    for line in lines:
        newlines.append(line)

        if line.startswith("log"):
            newlines.append("\n")
            newlines.append("should_transfer_files = YES\n")
            newlines.append("when_to_transfer_output = ON_EXIT\n")
#            newlines.append("transfer_output_files = higgsCombine*.root\n")
            newlines.append(f"output_destination = {EOS_DEST}\n")
            inserted = True

    if not inserted:
        print(f"WARNING: Could not patch {fname}")
        continue

    with open(fname, "w") as f:
        f.writelines(newlines)

    print(f"Patched {fname}")
