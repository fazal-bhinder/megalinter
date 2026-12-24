npx -y cspell@latest --no-progress -c .cspell.json megalinter/tests/test_megalinter/email_reporter_test.py megalinter/reporters/EmailReporter.py | tail
pip -q install -e . pytest 2>&1 | grep -v notice || true
python -m pytest -q megalinter/tests/test_megalinter/email_reporter_test.py 2>&1 | tail -5
