      ******************************************************************
      *  RMTREC  -  Lockbox staging record (one per remittance item)
      *
      *  Written by REMIT01, read by REMIT02/REMIT03.
      *  KSDS: AR.RMT.STAGING.  Key = RMT-BATCH-ID + RMT-SEQ-NO.
      *
      *  Length 320 bytes.  Do not reorder fields without re-IDCAMS.
      ******************************************************************
       01  RMT-STAGING-REC.
           05  RMT-BATCH-ID            PIC X(10).
           05  RMT-SEQ-NO              PIC 9(6).
           05  RMT-CAPTURE-DATE        PIC 9(8).
      *      ^^ CCYYMMDD as captured at the bureau (their clock).
           05  RMT-DEPOSIT-DATE        PIC 9(8).
      *      ^^ value date the bank credits us; usually capture+1 BD.
           05  RMT-CUSTOMER-ID         PIC X(10).
      *      Padded with leading spaces to match INVMSTR key.
           05  RMT-PAYMENT-METHOD      PIC X(02).
               88  RMT-PMT-CHECK       VALUE 'CK'.
               88  RMT-PMT-ACH         VALUE 'AC'.
               88  RMT-PMT-WIRE        VALUE 'WR'.
               88  RMT-PMT-CREDIT      VALUE 'CR'.
           05  RMT-CHECK-INFO.
               10  RMT-MICR-ROUTING    PIC 9(9).
               10  RMT-MICR-ACCOUNT    PIC X(17).
               10  RMT-CHECK-NUMBER    PIC 9(8).
           05  RMT-AMOUNTS.
               10  RMT-GROSS-AMT       PIC S9(11)V99 COMP-3.
               10  RMT-DISCOUNT-AMT    PIC S9(11)V99 COMP-3.
               10  RMT-DEDUCTION-AMT   PIC S9(11)V99 COMP-3.
               10  RMT-NET-APPLIED     PIC S9(11)V99 COMP-3.
      *        NET-APPLIED = GROSS - DISCOUNT - DEDUCTION (set by REMIT02)
           05  RMT-CCY-CODE            PIC X(03).
           05  RMT-FX-RATE             PIC S9(3)V9(7) COMP-3.
      *      Direct quote: 1 FCY = FX-RATE USD.  Filled at capture.
           05  RMT-INVOICE-LIST.
               10  RMT-INV-COUNT       PIC 9(3).
               10  RMT-INV-ENTRY OCCURS 25 TIMES
                                  DEPENDING ON RMT-INV-COUNT.
                   15  RMT-INV-NO      PIC X(15).
                   15  RMT-INV-AMT     PIC S9(11)V99 COMP-3.
           05  RMT-STATUS              PIC X(01).
               88  RMT-STAT-NEW        VALUE 'N'.
               88  RMT-STAT-APPLIED    VALUE 'A'.
               88  RMT-STAT-PARTIAL    VALUE 'P'.
               88  RMT-STAT-SUSPENSE   VALUE 'S'.
               88  RMT-STAT-RETURNED   VALUE 'R'.
               88  RMT-STAT-EXCEPT     VALUE 'X'.
           05  RMT-EXC-CODE            PIC X(04).
           05  RMT-USER-ID             PIC X(08).
           05  RMT-FILLER              PIC X(20).
