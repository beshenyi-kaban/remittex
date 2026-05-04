      ******************************************************************
      *  GLINTF  -  GL interface record (one per leg of double entry).
      *
      *  Written by REMIT04 to AR.GL.FEED, picked up by the corporate
      *  GL nightly poster.  Length 200.
      ******************************************************************
       01  GL-FEED-REC.
           05  GL-BATCH-ID             PIC X(10).
           05  GL-SEQ                  PIC 9(7).
           05  GL-POST-DATE            PIC 9(8).
           05  GL-ACCT                 PIC X(06).
           05  GL-DRCR                 PIC X(01).
               88  GL-DEBIT            VALUE 'D'.
               88  GL-CREDIT           VALUE 'C'.
           05  GL-CCY                  PIC X(03).
           05  GL-AMT-LCY              PIC S9(13)V99 COMP-3.
           05  GL-AMT-FCY              PIC S9(13)V99 COMP-3.
           05  GL-FX-RATE              PIC S9(3)V9(7) COMP-3.
           05  GL-SOURCE               PIC X(04) VALUE 'RMTX'.
           05  GL-REF                  PIC X(20).
           05  GL-DESC                 PIC X(40).
           05  GL-FILLER               PIC X(80).
