# SQL Assignment Test Report

- Run time: 2026-11-30T18:35:30+05:30
- MySQL server version: 8.4.9
- Test authentication: MySQL client login path `hcl_assignment3` for restricted account `hcl_assignment3`@`localhost`
- Schema administration: MySQL client login path `hcl_assignment3_admin`; grants are limited to each temporary test schema
- Passed: 45
- Failed: 0
- Unverified: 0

## Execution details

- Runner command: `python .\scripts\verify_assignment.py`.
- Each question is assigned a random `hcl_a3_<run-id>_qNN` schema; collisions are rejected rather than overwritten.
- Setup and verification data are isolated per question; update scenarios start from fresh fixture rows on each run.
- Only schemas created by this runner are eligible for cleanup; the temporary test-account grant is revoked even when `--keep-schemas` is selected.
- Cleanup verification: PASS: 45 runner-created schema(s) dropped; no test-account privileges remain on those schemas.

| Question | Status | Detail |
|---|---|---|
| Q01 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q02 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q03 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q04 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q05 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q06 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q07 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q08 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q09 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q10 | PASS | DDL structure, declared constraints, and applicable constraint/default probes verified. |
| Q11 | PASS | Inserted records and applicable default values matched expected rows. |
| Q12 | PASS | Inserted records and applicable default values matched expected rows. |
| Q13 | PASS | Inserted records and applicable default values matched expected rows. |
| Q14 | PASS | Inserted records and applicable default values matched expected rows. |
| Q15 | PASS | Inserted records and applicable default values matched expected rows. |
| Q16 | PASS | Selected columns and result rows matched the expected output. |
| Q17 | PASS | Selected columns and result rows matched the expected output. |
| Q18 | PASS | Selected columns and result rows matched the expected output. |
| Q19 | PASS | Selected columns and result rows matched the expected output. |
| Q20 | PASS | Selected columns and result rows matched the expected output. |
| Q21 | PASS | Selected columns and result rows matched the expected output. |
| Q22 | PASS | Selected columns and result rows matched the expected output. |
| Q23 | PASS | Selected columns and result rows matched the expected output. |
| Q24 | PASS | Selected columns and result rows matched the expected output. |
| Q25 | PASS | Selected columns and result rows matched the expected output. |
| Q26 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q27 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q28 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q29 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q30 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q31 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q32 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q33 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q34 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q35 | PASS | Before/after fixtures verified; changed and unchanged rows matched expected values. |
| Q36 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q37 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q38 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q39 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q40 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q41 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q42 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q43 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q44 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
| Q45 | PASS | Join/aggregation rows, unmatched records, and numeric totals matched expected output. |
