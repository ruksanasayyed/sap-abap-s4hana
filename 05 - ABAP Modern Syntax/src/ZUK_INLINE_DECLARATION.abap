REPORT ZUK_INLINE_DECLARATION.

TABLES: bkpf , bseg. "  Accounting Document Header Table, Accounting Document Segment / Line Items

"Declaring internal table structure
TYPES: BEGIN OF tp_bkpf,
         bukrs TYPE bkpf-bukrs,
         belnr TYPE bkpf-belnr,
         gjahr TYPE bkpf-gjahr,
       END OF tp_BKPF.

"data declaration
DATA: gt_bkpf TYPE STANDARD TABLE OF tp_bkpf,
      gs_bkpf TYPE tp_bkpf,
      lt_bkpf TYPE STANDARD TABLE OF bkpf,
      ls_bkpf TYPE bkpf,
      lt_bseg TYPE STANDARD TABLE OF bseg,
      ls_besg TYPE bseg.

"SELECTION SCREEN: Select Options
SELECTION-SCREEN: BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.

  SELECT-OPTIONS: S_bukrs	FOR bkpf-bukrs,
                  S_belnr	FOR bkpf-belnr,
                  S_gjahr	FOR bkpf-gjahr.

SELECTION-SCREEN: END OF BLOCK b1.

"Select queery

START-OF-SELECTION.

  "Limited Columns
  SELECT bukrs belnr gjahr FROM bkpf INTO TABLE gt_bkpf
    WHERE bukrs IN s_bukrs
    AND belnr IN s_belnr
    AND gjahr IN s_gjahr.

  "All COlumns
  SELECT * FROM bkpf INTO TABLE lt_bkpf
    WHERE bukrs IN s_bukrs
    AND belnr IN s_belnr
    AND gjahr IN s_gjahr.

  "LINE ITEM DATA.
  IF lt_bkpf[] IS NOT INITIAL.

    SORT lt_bkpf BY bukrs belnr gjahr.

    SELECT * FROM bseg INTO TABLE lt_bseg FOR ALL ENTRIES IN lt_bkpf
      WHERE bukrs = lt_bkpf-bukrs
      AND belnr = lt_bkpf-belnr
      AND gjahr = lt_bkpf-gjahr.

  ENDIF.

  cl_demo_output=>write( gt_bkpf ).
  cl_demo_output=>write( lt_bkpf ).
  cl_demo_output=>display( lt_bseg ).

END-OF-SELECTION.