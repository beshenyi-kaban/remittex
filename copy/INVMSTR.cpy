      ******************************************************************
      *  INVMSTR  -  Open AR invoice master record.
      *
      *  VSAM KSDS, key = INV-CUSTOMER-ID (10) + INV-NUMBER (15).
      *  Closed (paid in full) invoices are archived nightly to
      *  AR.INV.HIST and removed from the master.
      ******************************************************************
       01  INV-MASTER-REC.
           05  INV-KEY.
               10  INV-CUSTOMER-ID     PIC X(10).
               10  INV-NUMBER          PIC X(15).
           05  INV-ISSUE-DATE          PIC 9(8).
           05  INV-DUE-DATE            PIC 9(8).
           05  INV-CCY                 PIC X(03).
           05  INV-ORIG-AMT            PIC S9(11)V99 COMP-3.
           05  INV-OPEN-AMT            PIC S9(11)V99 COMP-3.
           05  INV-TERMS.
               10  INV-DISC-PCT        PIC S9(2)V9(4) COMP-3.
               10  INV-DISC-DAYS       PIC 9(3).
      *        E.g.  2/10 net 30  -> DISC-PCT = 02.0000, DISC-DAYS = 010.
           05  INV-LAST-PAID-DATE      PIC 9(8).
           05  INV-STATUS              PIC X(01).
               88  INV-OPEN            VALUE 'O'.
               88  INV-PARTIAL         VALUE 'P'.
               88  INV-DISPUTED        VALUE 'D'.
               88  INV-CLOSED          VALUE 'C'.
           05  INV-DISPUTE-CODE        PIC X(04).
           05  INV-FILLER              PIC X(40).
