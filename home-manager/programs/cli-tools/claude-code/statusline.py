#!/usr/bin/env python3
"""Claude Code statusline: model:effort | context % | project | git branch."""

import json
import os
import subprocess
import sys

RESET = "\033[0m"
GREEN = "\033[32m"
BLUE = "\033[34m"
YELLOW = "\033[33m"
RED = "\033[31m"

# (threshold, color) checked from highest to lowest
CONTEXT_COLORS = [(80, RED), (60, YELLOW), (40, BLUE), (20, GREEN)]


def context_color(pct: int) -> str:
    for threshold, color in CONTEXT_COLORS:
        if pct > threshold:
            return color
    return RESET


def git(cwd: str, *args: str) -> str | None:
    try:
        result = subprocess.run(
            ["git", "-C", cwd, *args],
            capture_output=True,
            text=True,
            timeout=2,
        )
    except (OSError, subprocess.TimeoutExpired):
        return None
    if result.returncode != 0:
        return None
    return result.stdout.strip() or None


def git_branch(cwd: str) -> str | None:
    """Return the current branch, or None if cwd is not in a git repo."""
    branch = git(cwd, "rev-parse", "--abbrev-ref", "HEAD")
    if branch == "HEAD":  # detached HEAD: fall back to short hash
        return git(cwd, "rev-parse", "--short", "HEAD")
    return branch


def main() -> None:
    data = json.load(sys.stdin)

    model = data.get("model", {}).get("display_name", "?")
    effort = (data.get("effort") or {}).get("level")
    cwd = data.get("workspace", {}).get("current_dir") or os.getcwd()
    pct = int((data.get("context_window") or {}).get("used_percentage") or 0)

    parts = [
        f"{model}:{effort}" if effort else model,
        f"{context_color(pct)}{pct}% context{RESET}",
        f" {os.path.basename(cwd.rstrip(os.sep)) or cwd}",
    ]

    branch = git_branch(cwd)
    if branch:
        parts.append(f"{GREEN}󰊢 {branch}{RESET}")

    print(" | ".join(parts))


if __name__ == "__main__":
    main()
