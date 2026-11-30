# Validation suite

`python tests/validate_hub.py` performs structural and manifest checks. `python tests/context_loading.py` checks selective reference paths and duplicate skill files. `python tests/security_scan.py` detects high-confidence secret patterns. `python tests/routing_harness.py` checks a transparent keyword baseline over the declared cases; it is a routing sanity check, not an AI evaluation. Integration checks require a real host, ChatGPT upload, or a known authorized GitHub repository.
