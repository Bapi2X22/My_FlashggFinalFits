from pathlib import Path
import re

for subfile in Path(".").rglob("*.sub"):
    text = subfile.read_text()

    if re.search(r'^\+?JobFlavour\s*=.*$', text, flags=re.MULTILINE):
        text = re.sub(
            r'^\+?JobFlavour\s*=.*$',
            '+JobFlavour = "workday"',
            text,
            flags=re.MULTILINE,
        )
    else:
        text += '\n+JobFlavour = "workday"\n'

    subfile.write_text(text)
    print(f"Patched {subfile}")
