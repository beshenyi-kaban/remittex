# remittex

Wholesale **lockbox / remittance capture** subsystem for IBM z/OS.
Batch COBOL (Enterprise COBOL 6.x) with embedded DB2 SQL, VSAM KSDS for
the open-invoice master, and BAI2/X9.37 derived input from the lockbox
service bureau.

## Scope

The library is the back-office cut of a corporate AR lockbox: the bank
captures customer remittances on our behalf (paper checks + ACH credit
plus the OCR'd remittance advice), drops a nightly tape (now SFTP),
and our overnight cycle:

1. **REMIT01** parses the bureau extract, validates MICR routing,
   classifies wholetail vs retail items, builds the daily batch
   header and writes the staging KSDS (`AR.RMT.STAGING`).
2. **REMIT02** opens each item, applies cash to open invoices using
   either the customer's invoice list (preferred) or the
   pay-on-oldest fallback, posts deductions, and routes
   unidentified cash to a suspense ledger.
3. **REMIT03** processes ACH returns (R-codes), NSF reversals,
   and stop-payments; reverses prior application, and flags the
   originating batch.
4. **REMIT04** sweeps the day's posted items and emits the GL feed
   (double-entry, debit Cash, credit AR / Suspense / Discount /
   Writeoff) into the corporate ledger interface dataset.

Shared utilities (`RMTUTL`, `RMTVAL`) provide rounding, julian
date math, the MICR transit-number check digit, and the
EBCDIC-signed-overpunch unwinder used on the bureau's amount fields.

## Operational notes

* All money is `PIC S9(11)V99 COMP-3` (packed). Rates are
  `S9(3)V9(7) COMP-3`. FX is direct quote (USD per FCY) for legs
  where the pay currency is not USD.
* The capture program runs single-threaded; REMIT02/03/04 run
  with intent-share locks against the invoice master and use
  `WITH HOLD` cursors so a long-running batch can checkpoint.
* Suspense GL account is `999100` (configured in `RMTCONS`).
* The aging buckets at GL post are 0-30 / 31-60 / 61-90 / 91-120 / 120+.

## Layout

```
src/      COBOL programs
copy/     copybooks (records, constants, GL interface)
jcl/      job streams + procs
ddl/      DB2 DDL + VSAM defines
sample/   redacted sample input + expected register
doc/      operations runbook
```

## Build

Standard `IGYCRCTL` compile + bind under z/OS. A makefile-style
proc is in `jcl/REMITBLD.jcl` for shops on z/OS Connect / GitLab.
