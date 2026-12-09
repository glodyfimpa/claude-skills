"""Calendar deletion contract of the weekly-planner.

Two guarantees, checked on the skill text because the skill is prose run by an agent:
1. `calendar_delete_mode` defaults to `apply` (delete with proof, backup in the note,
   one report line); `propose` is the opt-in dry-run.
2. An event organized by someone else, an invitation, or an event on a shared or another
   person's calendar is never a `[-]` and is never deleted, in any mode.
"""

import re
from pathlib import Path

SKILL_DIR = Path(__file__).resolve().parent.parent / "weekly-planner"
SKILL = (SKILL_DIR / "SKILL.md").read_text(encoding="utf-8")
PARAMS = (SKILL_DIR / "references" / "planning-parameters.md").read_text(encoding="utf-8")


def section(text, start, end):
    match = re.search(re.escape(start) + r"(.*?)" + re.escape(end), text, re.DOTALL)
    assert match, f"section {start!r} not found"
    return match.group(1)


def test_parameter_table_defaults_to_apply():
    row = next(line for line in PARAMS.splitlines() if line.startswith("| `calendar_delete_mode`"))
    default = row.rstrip("| ").split("|")[-1].strip()
    assert default == "`apply`", row


def test_skill_names_apply_as_the_default():
    block = section(SKILL, "### Calendar deletions", "### Scheduled-task housekeeping")
    assert re.search(r"`calendar_delete_mode: apply`\*\*\s*\(the default\)", block)
    assert not re.search(r"`calendar_delete_mode: propose`\*\*\s*\(the default\)", block)


def test_phase_2_never_marks_events_of_others():
    block = section(SKILL, "**Events that leave the calendar.**", "**The two work fascia")
    assert "organized by someone else" in block
    assert "never a `[-]`" in block


def test_phase_4_rechecks_ownership_before_deleting():
    block = section(SKILL, "### Calendar deletions", "### Scheduled-task housekeeping")
    assert "the organizer is someone else" in block and "not the user's own" in block
    assert "`elencato`" in block.split("`calendar_delete_mode: apply`")[1]
