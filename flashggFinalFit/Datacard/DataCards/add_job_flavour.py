import glob

JOBFLAVOUR = 'microcentury'

for subfile in glob.glob("condor_HybridNew*.sub"):
    with open(subfile, "r") as f:
        lines = f.readlines()

    # Skip if already present
    if any("JobFlavour" in line for line in lines):
        print(f"[SKIP] {subfile} already has JobFlavour")
        continue

    new_lines = []
    inserted = False

    for line in lines:
        new_lines.append(line)

        # Insert after output_destination if present
        if line.strip().startswith("output_destination"):
            new_lines.append(f'+JobFlavour = "{JOBFLAVOUR}"\n')
            inserted = True

    # Fallback: insert before queue
    if not inserted:
        new_lines = []
        for line in lines:
            if line.strip().startswith("queue"):
                new_lines.append(f'+JobFlavour = "{JOBFLAVOUR}"\n')
            new_lines.append(line)

    with open(subfile, "w") as f:
        f.writelines(new_lines)

    print(f"[PATCHED] {subfile}")
