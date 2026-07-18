#!/bin/bash

# Usage:
#   ./check_and_resubmit.sh          # Submit bad jobs
#   ./check_and_resubmit.sh dryrun   # Only print jobs to be submitted

DRYRUN=0
if [[ "$1" == "dryrun" ]]; then
    DRYRUN=1
    echo "Running in DRY-RUN mode. No jobs will be submitted."
fi

LOGDIR=check_logs
mkdir -p "$LOGDIR"

BADLIST=bad_files.txt
> "$BADLIST"

for f in higgsCombine.Test.HybridNew.mH*.quant*.root; do
    [ -f "$f" ] || continue

    echo "Checking $f"

    hadd -f /tmp/test.root "$f" >"$LOGDIR/check.log" 2>&1

    if grep -q "trying to recover" "$LOGDIR/check.log"; then
        echo "BAD: $f"
        echo "$f" >> "$BADLIST"

        # Extract mass
        mass=$(echo "$f" | sed -E 's/.*mH([0-9]+).*/\1/')

        # Extract quantile (e.g. 0.500)
        quant=$(echo "$f" | sed -E 's/.*quant([0-9.]+)\.root/\1/')

        # Convert 0.500 -> 0500
        q=$(printf "%04d" $(echo "$quant*1000" | bc | cut -d. -f1))

        subfile="condor_HybridNew_m${mass}_q${q}.sub"

        if [ ! -f "$subfile" ]; then
            echo "Submit file not found: $subfile"
            continue
        fi

        if [ "$DRYRUN" -eq 1 ]; then
            echo "Would submit: $subfile"
        else
            echo "Submitting: $subfile"
            condor_submit --spool "$subfile"
        fi
    fi
done

echo
echo "Finished."
echo "Bad files written to $BADLIST"
