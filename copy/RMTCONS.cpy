      ******************************************************************
      *  RMTCONS  -  Site-wide constants for the remittance cycle.
      *
      *  Edit only after coordinating with Treasury and the GL team.
      ******************************************************************
       01  RMT-CONSTANTS.
           05  K-SUSPENSE-GL           PIC X(06) VALUE '999100'.
           05  K-CASH-GL               PIC X(06) VALUE '101010'.
           05  K-AR-GL                 PIC X(06) VALUE '120000'.
           05  K-DISCOUNT-GL           PIC X(06) VALUE '450200'.
           05  K-WRITEOFF-GL           PIC X(06) VALUE '610500'.
           05  K-FX-GAIN-GL            PIC X(06) VALUE '720100'.
           05  K-FX-LOSS-GL            PIC X(06) VALUE '720200'.

      *    Tolerance for short-pay auto-writeoff (USD).  Cash short
      *    by less than this is written off to 610500 instead of
      *    leaving the invoice partial.  Per Treasury policy 2019-04.
           05  K-WRITEOFF-TOL          PIC S9(5)V99 COMP-3 VALUE +5.00.

      *    Aging bucket boundaries in days past due.
           05  K-AGE-CURRENT-MAX       PIC 9(3) VALUE 030.
           05  K-AGE-30-MAX            PIC 9(3) VALUE 060.
           05  K-AGE-60-MAX            PIC 9(3) VALUE 090.
           05  K-AGE-90-MAX            PIC 9(3) VALUE 120.

      *    MICR ABA routing check digit weights, ANSI X9 standard:
      *    positions 1..8 weighted, position 9 is the check digit.
           05  K-MICR-WEIGHTS.
               10  PIC 9 VALUE 3.
               10  PIC 9 VALUE 7.
               10  PIC 9 VALUE 1.
               10  PIC 9 VALUE 3.
               10  PIC 9 VALUE 7.
               10  PIC 9 VALUE 1.
               10  PIC 9 VALUE 3.
               10  PIC 9 VALUE 7.
           05  K-MICR-WEIGHTS-R REDEFINES K-MICR-WEIGHTS.
               10  K-MICR-W            PIC 9 OCCURS 8 TIMES.

      *    Currency rounding: number of decimals.  JPY=0, others=2.
           05  K-CCY-ROUND.
               10  PIC X(3) VALUE 'USD'.  10 PIC 9 VALUE 2.
               10  PIC X(3) VALUE 'EUR'.  10 PIC 9 VALUE 2.
               10  PIC X(3) VALUE 'GBP'.  10 PIC 9 VALUE 2.
               10  PIC X(3) VALUE 'JPY'.  10 PIC 9 VALUE 0.
               10  PIC X(3) VALUE 'CHF'.  10 PIC 9 VALUE 2.
               10  PIC X(3) VALUE 'CAD'.  10 PIC 9 VALUE 2.
           05  K-CCY-ROUND-R REDEFINES K-CCY-ROUND.
               10  K-CCY-ENTRY OCCURS 6 TIMES.
                   15  K-CCY-CODE      PIC X(3).
                   15  K-CCY-DEC       PIC 9.
