from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
REPO_DIR = SCRIPT_DIR.parent
ROUTING_FILE = REPO_DIR / "claude-routing" / "CLAUDE.md"

CLAUDE_DIR = Path("~/.claude").expanduser()
CLAUDE_MD = CLAUDE_DIR / "CLAUDE.md"

START_TAG = "<!-- econ-workflow-routing:start -->"
END_TAG = "<!-- econ-workflow-routing:end -->"


def snippet() -> str:
    routing_content = ROUTING_FILE.read_text(encoding="utf-8").strip()
    return f"{START_TAG}\n{routing_content}\n{END_TAG}\n"


def install() -> int:
    if not ROUTING_FILE.exists():
        print(f"Routing template not found: {ROUTING_FILE}", file=sys.stderr)
        return 1

    CLAUDE_DIR.mkdir(parents=True, exist_ok=True)
    existing = CLAUDE_MD.read_text(encoding="utf-8") if CLAUDE_MD.exists() else ""

    pattern = re.compile(
        re.escape(START_TAG) + r".*?" + re.escape(END_TAG) + r"\n?",
        re.DOTALL,
    )

    if pattern.search(existing):
        print("Routing block already present in CLAUDE.md, updating...")
        new_content = pattern.sub(lambda _: snippet(), existing)
    else:
        sep = "\n" if existing and not existing.endswith("\n") else ""
        new_content = existing + sep + snippet()

    CLAUDE_MD.write_text(new_content, encoding="utf-8")
    print(f"Routing table installed to {CLAUDE_MD}")
    return 0


def uninstall() -> int:
    if not CLAUDE_MD.exists():
        print("CLAUDE.md not found.")
        return 0

    existing = CLAUDE_MD.read_text(encoding="utf-8")
    pattern = re.compile(
        re.escape(START_TAG) + r".*?" + re.escape(END_TAG) + r"\n?",
        re.DOTALL,
    )

    if not pattern.search(existing):
        print("No routing block found in CLAUDE.md.")
        return 0

    new_content = pattern.sub("", existing)
    CLAUDE_MD.write_text(new_content, encoding="utf-8")
    print("Routing table removed from CLAUDE.md.")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Install or uninstall econ-workflow routing.")
    parser.add_argument("--uninstall", action="store_true", help="Remove routing from CLAUDE.md.")
    args = parser.parse_args()
    return uninstall() if args.uninstall else install()


if __name__ == "__main__":
    sys.exit(main())
