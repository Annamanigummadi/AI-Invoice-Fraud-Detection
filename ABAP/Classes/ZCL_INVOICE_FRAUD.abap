CLASS zcl_invoice_fraud DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    TYPES ty_amount TYPE p LENGTH 10 DECIMALS 2.
    METHODS check_invoice
      IMPORTING
        iv_invoice_id TYPE i
        iv_vendor_id  TYPE i
        iv_amount     TYPE ty_amount
      RETURNING
        VALUE(rv_risk) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_invoice_fraud IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
  DATA lv_risk TYPE string.
  lv_risk = check_invoice(
    iv_invoice_id = 101
    iv_vendor_id  = 501
    iv_amount     = 25000 ).
  out->write( |Invoice 101: { lv_risk }| ).
  lv_risk = check_invoice(
    iv_invoice_id = 102
    iv_vendor_id  = 502
    iv_amount     = 75000 ).
  out->write( |Invoice 102: { lv_risk }| ).
  lv_risk = check_invoice(
    iv_invoice_id = 103
    iv_vendor_id  = 503
    iv_amount     = 150000 ).
  out->write( |Invoice 103: { lv_risk }| ).
  lv_risk = check_invoice(
    iv_invoice_id = 104
    iv_vendor_id  = 504
    iv_amount     = 0 ).
  out->write( |Invoice 104: { lv_risk }| ).
ENDMETHOD.
  METHOD check_invoice.
  IF iv_amount <= 0.
    rv_risk = 'INVALID'.
  ELSEIF iv_amount >= 100000.
    rv_risk = 'HIGH'.
  ELSEIF iv_amount >= 50000.
    rv_risk = 'MEDIUM'.
  ELSE.
    rv_risk = 'LOW'.
  ENDIF.
ENDMETHOD.

ENDCLASS.
