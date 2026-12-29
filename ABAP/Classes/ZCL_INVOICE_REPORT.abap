CLASS zcl_invoice_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_invoice_report IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    SELECT *
      FROM zi_invoice_analysis
      INTO TABLE @DATA(lt_invoices).
    DATA: lv_total   TYPE i,
          lv_high    TYPE i,
          lv_medium  TYPE i,
          lv_low     TYPE i,
          lv_invalid TYPE i,
          lv_amount  TYPE p LENGTH 15 DECIMALS 2.
    LOOP AT lt_invoices INTO DATA(ls_invoice).
      lv_total = lv_total + 1.
      lv_amount = lv_amount + ls_invoice-Amount.
      CASE ls_invoice-RiskLevel.
        WHEN 'HIGH'.
          lv_high = lv_high + 1.
        WHEN 'MEDIUM'.
          lv_medium = lv_medium + 1.
        WHEN 'LOW'.
          lv_low = lv_low + 1.
        WHEN 'INVALID'.
          lv_invalid = lv_invalid + 1.
      ENDCASE.
    ENDLOOP.
    out->write( '===== INVOICE RISK SUMMARY =====' ).
    out->write( |Total Invoices: { lv_total }| ).
    out->write( |HIGH Risk: { lv_high }| ).
    out->write( |MEDIUM Risk: { lv_medium }| ).
    out->write( |LOW Risk: { lv_low }| ).
    out->write( |INVALID Invoices: { lv_invalid }| ).
    out->write( |Total Invoice Amount: { lv_amount }| ).
  ENDMETHOD.

ENDCLASS.
