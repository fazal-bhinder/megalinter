python -m pip install -q -e . jsonschema pytest pytest-timeout black isort flake8 pylint mypy 2>&1 | tail -2
F="megalinter/reporters/BitbucketCommentReporter.py megalinter/tests/test_megalinter/bitbucket_comment_reporter_test.py"
T=megalinter/tests/test_megalinter
black --check $F; isort --check --profile black $F; flake8 --config .github/linters/.flake8 $F 2>/dev/null || flake8 --max-line-length 200 $F
env -u GITHUB_WORKSPACE python -m pytest $T/bitbucket_comment_reporter_test.py $T/github_comment_reporter_test.py $T/jira_reporter_test.py $T/ci_providers_test.py $T/jenkins_ci_vars_test.py $T/utils_reporter_test.py $T/lazy_imports_test.py -q --timeout=300
git fetch -q --depth 1 https://github.com/oxsecurity/megalinter.git main; git checkout -q FETCH_HEAD -- megalinter/reporters/BitbucketCommentReporter.py
echo OLD; env -u GITHUB_WORKSPACE python -m pytest $T/bitbucket_comment_reporter_test.py -q --timeout=300 && echo "OLD PASSED (bad)" || echo "OLD FAILED (expected)"
