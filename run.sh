python -m pip install -q -e . jsonschema pytest pytest-timeout black isort flake8 2>&1 | tail -2
T=megalinter/tests/test_megalinter
F="megalinter/llm_advisor.py $T/test_llm_advisor_integration.py"
black --check $F; isort --check --profile black $F; flake8 --max-line-length 200 $F
env -u GITHUB_WORKSPACE python -m pytest $T/test_llm_advisor_integration.py $T/test_llm_providers_http.py $T/utils_reporter_test.py $T/lazy_imports_test.py -q --timeout=300
sed -i 's/self.provider_name in \["ollama", "huggingface"\] or any(/any(/' megalinter/llm_advisor.py
echo OLD; env -u GITHUB_WORKSPACE python -m pytest $T/test_llm_advisor_integration.py -q --timeout=300 && echo "OLD PASSED (bad)" || echo "OLD FAILED (expected)"
