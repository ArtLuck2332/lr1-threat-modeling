#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p outputs
if [ ! -x .venv/bin/python ]; then python3 -m venv .venv; fi
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -m pip show pytm
.venv/bin/python model/helpdesk.py --dfd > outputs/diagram.dot
dot -Tpng -Gdpi=180 outputs/diagram.dot -o outputs/diagram.png
.venv/bin/python model/helpdesk.py --report templates/report.md > outputs/threats.md
test -s outputs/diagram.png
test -s outputs/threats.md
printf '\nPotential threats: '
grep -c '^### ' outputs/threats.md
ls -lh outputs/diagram.png outputs/threats.md
