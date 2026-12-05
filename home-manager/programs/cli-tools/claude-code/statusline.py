#!/usr/bin/env python3
"""Claude Code statusline.

Line 1: model | ctx % (tokens/window) | cost | project | git branch + state
Line 2: prompt-cache stats (prompt_cache)
"""

import json
import os
import subprocess
import sys
from datetime import datetime

RESET = "\033[0m"
GREEN = "\033[32m"
BLUE = "\033[34m"
YELLOW = "\033[33m"
RED = "\033[31m"
CYAN = "\033[36m"

# (threshold, color) checked from highest to lowest
CONTEXT_COLORS = [(80, RED), (60, YELLOW), (40, BLUE), (20, GREEN)]



def human(n: float) -> str:
    """Format a token count with a k/M/B suffix, e.g. 61234 -> 61.2k."""
    for suffix, size in (("B", 1e9), ("M", 1e6), ("k", 1e3)):
        if abs(n) >= size:
            value = f"{n / size:.1f}".rstrip("0").rstrip(".")
            return f"{value}{suffix}"
    return str(int(n))


def context_color(pct: int) -> str:
    for threshold, color in CONTEXT_COLORS:
        if pct > threshold:
            return color
    return RESET


def git(cwd: str, *args: str) -> str | None:
    """Run git in cwd; return stripped stdout ("" if empty), or None on failure."""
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
    return result.stdout.strip()


def git_segment(cwd: str) -> str | None:
    """Return '󰊢 branch state', or None if cwd is not in a git repo."""
    branch = git(cwd, "rev-parse", "--abbrev-ref", "HEAD")
    if not branch:
        return None
    if branch == "HEAD":  # detached HEAD: fall back to short hash
        branch = git(cwd, "rev-parse", "--short", "HEAD") or "HEAD"
    status = git(cwd, "status", "--porcelain")
    state = f"{RED}{RESET}" if status else f"{GREEN}{RESET}"
    return f"{GREEN}󰊢 {branch} {state}"


def cache_segment(cache: dict) -> str:
    """Format Claude Code's prompt_cache stats."""
    expires_at = cache.get("expires_at")
    if expires_at is None:
        warm = "cache cold"
    else:
        expires = datetime.fromtimestamp(expires_at)
        state = "warm until" if cache.get("warm") else "expired at"
        warm = f"cache {state} {expires:%H:%M}"

    ratio = cache.get("hit_ratio")
    hit = f"{ratio * 100:.0f}%" if ratio is not None else "-"
    misses = cache.get("misses") or 0
    recache = cache.get("miss_recache_tokens") or 0

    return f"{warm} | hit {hit} | miss {misses} ({human(recache)})"


def main() -> None:
    data = json.load(sys.stdin)

    model = (data.get("model") or {}).get("display_name", "?")
    workspace = data.get("workspace") or {}
    cwd = workspace.get("current_dir") or os.getcwd()
    project_dir = workspace.get("project_dir") or cwd
    context = data.get("context_window") or {}
    pct = int(context.get("used_percentage") or 0)
    tokens = context.get("total_input_tokens") or 0
    window = context.get("context_window_size") or 0
    cost = (data.get("cost") or {}).get("total_cost_usd") or 0

    parts = [
        model,
        f"{context_color(pct)}ctx {pct}% ({human(tokens)}/{human(window)}){RESET}",
        f"${cost:.2f}",
        f"{YELLOW} {os.path.basename(project_dir.rstrip(os.sep)) or project_dir}{RESET}",
    ]
    git_part = git_segment(cwd)
    if git_part:
        parts.append(git_part)

    print(" | ".join(parts))
    print(f"{CYAN}{cache_segment(data.get('prompt_cache') or {})}{RESET}")


if __name__ == "__main__":
    main()
