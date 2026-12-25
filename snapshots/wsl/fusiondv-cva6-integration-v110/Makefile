
SHELL := /bin/bash
CASE ?= amo_misaligned
LAST := .last_directed_run

SUMMARY = python3 -c 'import json,sys; r=json.load(open(sys.argv[1]))["results"][0]; c=r.get("comparison",{}); ok=r.get("pass_scoped") and not r.get("quarantined"); print("[{}] {} | {} | commits RTL/Spike: {}/{} | mismatch: {} | rc: {}".format("PASS scoped" if ok else "NOT PASS",r.get("case"),c.get("status"),c.get("rtl_commits"),c.get("spike_commits"),c.get("first_mismatch"),c.get("return_codes"))); print("Scope: runner comparison, not full signoff")'

.PHONY: help list test result result-full diff diff-full logs all

help:
	@echo "make list                - Danh sach testcase"
	@echo "make test CASE=ten       - Chay mot testcase"
	@echo "make result              - PASS/FAIL ngan gon"
	@echo "make diff                - Ket qua mismatch"
	@echo "make logs                - Duong dan log"
	@echo "make result-full         - JSON day du"
	@echo "make diff-full           - Comparison JSON day du"
	@echo "make all                 - Chay tat ca registered directed cases"

list:
	@python3 -c 'import json; d=json.load(open("tools/branch_a/directed_recipes.json")); print("\n".join(sorted(d)))'

test:
	@out="experiments/manual_directed/my_$(CASE)_$$(date +%Y%m%d_%H%M%S)_$$$$"; \
	printf '%s\n%s\n' "$(CASE)" "$$out" > "$(LAST)"; \
	log="$$out.console.log"; \
	echo "=== RUN $(CASE) ==="; \
	echo "Output: $$out"; \
	echo "Console log: $$log"; \
	rc=0; \
	python3 tools/branch_a/run_directed.py \
	  --case "$(CASE)" --out "$$out" > "$$log" 2>&1 || rc=$$?; \
	echo "=== RESULT ==="; \
	if [ -f "$$out/results.json" ]; then \
	  $(SUMMARY) "$$out/results.json"; \
	else \
	  echo "[INCOMPLETE/ERROR] Runner exit code: $$rc"; \
	  tail -n 12 "$$log"; \
	fi; \
	echo "Exit code: $$rc"; \
	exit $$rc

result:
	@if [ ! -f "$(LAST)" ]; then \
	  echo "Chua co lan chay nao"; exit 1; \
	fi; \
	out=$$(sed -n '2p' "$(LAST)"); \
	if [ -f "$$out/results.json" ]; then \
	  $(SUMMARY) "$$out/results.json"; \
	else \
	  echo "[INCOMPLETE] Chua co results.json"; \
	  echo "Xem: $$out.console.log"; \
	fi

result-full:
	@out=$$(sed -n '2p' "$(LAST)"); \
	python3 -m json.tool "$$out/results.json"

diff:
	@if [ ! -f "$(LAST)" ]; then \
	  echo "Chua co lan chay nao"; exit 1; \
	fi; \
	c=$$(sed -n '1p' "$(LAST)"); \
	out=$$(sed -n '2p' "$(LAST)"); \
	f="$$out/$$c/run/comparison.json"; \
	if [ -f "$$f" ]; then \
	  python3 -c 'import json,sys; c=json.load(open(sys.argv[1])); print("STATUS:",c.get("status")); print("RTL/SPIKE COMMITS:",c.get("rtl_commits"),"/",c.get("spike_commits")); print("FIRST MISMATCH:",json.dumps(c.get("first_mismatch"),indent=2)); print("RETURN CODES:",c.get("return_codes"))' "$$f"; \
	else \
	  echo "Chua co comparison.json"; \
	fi

diff-full:
	@c=$$(sed -n '1p' "$(LAST)"); \
	out=$$(sed -n '2p' "$(LAST)"); \
	python3 -m json.tool "$$out/$$c/run/comparison.json"

logs:
	@out=$$(sed -n '2p' "$(LAST)"); \
	echo "Console: $$out.console.log"; \
	if [ -d "$$out" ]; then \
	  find "$$out" -type f | sort; \
	else \
	  echo "Chua co output"; \
	fi

all:
	@mkdir -p reports/local_runs; \
	summary="reports/local_runs/regression_$$(date +%Y%m%d_%H%M%S)_$$$$.tsv"; \
	printf 'case\texit_code\toutput\n' > "$$summary"; \
	total=0; pass=0; fail=0; \
	for c in $$(python3 -c 'import json; print(" ".join(sorted(json.load(open("tools/branch_a/directed_recipes.json")))))'); do \
	  total=$$((total+1)); \
	  echo "=== TEST $$total: $$c ==="; \
	  if $(MAKE) --no-print-directory test CASE="$$c"; then \
	    rc=0; pass=$$((pass+1)); \
	  else \
	    rc=$$?; fail=$$((fail+1)); \
	  fi; \
	  out=$$(sed -n '2p' "$(LAST)"); \
	  printf '%s\t%s\t%s\n' "$$c" "$$rc" "$$out" >> "$$summary"; \
	done; \
	echo "=== REGRESSION SUMMARY ==="; \
	echo "Total: $$total | Runner PASS: $$pass | Not PASS: $$fail"; \
	echo "Summary: $$summary"; \
	test "$$fail" -eq 0
