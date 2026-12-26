#!/usr/bin/env python3
"""Print the GitHub release notes of one version from .github/release-notes.md."""
import re
import sys
from pathlib import Path

CERT = "bd7d6ea3bb80a4b4210435a20ca95f7862d167036fd930c1b21eb31c17b675c1"
REPO = "https://github.com/DominoLeChat/jmgo-settings-pro"


def notes(source, version, code):
    found = re.search(rf"^## {re.escape(version)} · (.+?)\n(.*?)(?=^## |\Z)",
                      source, re.M | re.S)
    if not found or not found.group(2).strip():
        raise SystemExit(f".github/release-notes.md has no notes for {version}")
    return f"""## {found.group(1)}

{found.group(2).strip()}

---

### 📦 Install
On the projector, open **System → Check for app updates**, or install **JMGO-Setting-Pro-{version}.apk** below over your current version. See the [installation guide]({REPO}#installation).

| Projector | Firmware | versionCode |
|---|---|---|
| N5S Ultra Max (KD11CN) | 1.1.52.6 | {code} |

<sub>Signing certificate SHA-256: `{CERT}`</sub>
"""


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: release-notes.py VERSION VERSION_CODE")
    text = (Path(__file__).resolve().parent.parent / ".github/release-notes.md").read_text(encoding="utf-8")
    sys.stdout.write(notes(text, sys.argv[1], sys.argv[2]))
