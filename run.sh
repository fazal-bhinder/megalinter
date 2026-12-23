python -m pip install -q -e . jsonschema pytest pytest-timeout black isort flake8 2>&1 | tail -2
F="megalinter/reporters/EmailReporter.py megalinter/tests/test_megalinter/email_reporter_test.py"
T=megalinter/tests/test_megalinter
black --check $F; isort --check --profile black $F; flake8 --max-line-length 200 $F
env -u GITHUB_WORKSPACE python -m pytest $T/email_reporter_test.py $T/github_comment_reporter_test.py $T/lazy_imports_test.py -q --timeout=300
sed -i 's/\["From"\] = sender/["From"] = "mega-linter@gmail.com"/' megalinter/reporters/EmailReporter.py
echo OLD; env -u GITHUB_WORKSPACE python -m pytest $T/email_reporter_test.py -q --timeout=300 && echo "OLD PASSED (bad)" || echo "OLD FAILED (expected)"
