#!/usr/bin/env bash
# check-forms.sh: fails when the organisation's default issue forms are not the three forms and
# the config the-hardline relies on. An earlier set of forms was merged as a commit that deleted
# the Markdown templates but never added the new files, and nothing noticed; this check reads the
# files themselves, so a change that leaves a form out fails before it merges.
set -euo pipefail
cd "$(dirname "$0")/../ISSUE_TEMPLATE"

want="config.yml feature.yml fix.yml owner-step.yml"
have=$(ls | tr '\n' ' ' | sed 's/ $//')
[[ $have == "$want" ]] || { echo "::error::ISSUE_TEMPLATE holds '$have', expected '$want'"; exit 1; }

python3 -I - <<'PY'
import sys, yaml
def fail(m): print(f"::error::{m}"); sys.exit(1)
cfg = yaml.safe_load(open("config.yml"))
if cfg.get("blank_issues_enabled") is not False:
    fail("config.yml must set blank_issues_enabled: false")
want_type = {"feature.yml": "Feature", "fix.yml": "Bug", "owner-step.yml": "Task"}
for f, t in want_type.items():
    d = yaml.safe_load(open(f))
    for k in ("name", "description", "body", "type"):
        if not d.get(k): fail(f"{f} has no {k}")
    if d["type"] != t: fail(f"{f} type is {d['type']}, expected {t}")
    fields = [b for b in d["body"] if b["type"] != "markdown"]
    if not fields: fail(f"{f} has no field")
    labels = [b["attributes"]["label"] for b in fields]
    if len(set(labels)) != len(labels): fail(f"{f} repeats a label")
    if "Done when" not in labels: fail(f"{f} has no Done when field")
    if any(l.lower() == "go" for l in labels): fail(f"{f} has a Go field; the go is the owner's")
def fields_of(f):
    return [b["attributes"]["label"] for b in yaml.safe_load(open(f))["body"] if b["type"] != "markdown"]
if fields_of("feature.yml") != ["Problem", "Proposed solution", "Impact", "Done when"]:
    fail("feature.yml holds Problem, Proposed solution, Impact and Done when")
if fields_of("fix.yml") != ["Summary", "Steps to reproduce", "Expected", "Actual", "Evidence", "Impact", "Done when", "Fix"]:
    fail("fix.yml holds the Bug headings, then Done when and Fix")
if yaml.safe_load(open("fix.yml")).get("labels"):
    fail("fix.yml sets no label; the issue type says it is a Bug")
print("forms ok: feature fix owner-step, blank issues off")
PY
