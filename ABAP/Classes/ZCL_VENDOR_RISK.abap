CLASS zcl_vendor_risk DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_vendor_risk IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    SELECT vendor_id,
           COUNT( * ) AS total_invoices,
           SUM( CASE
                  WHEN risk_level = 'HIGH' THEN 1
                  ELSE 0
                END ) AS high_risk_count
      FROM zinvoice_data
      GROUP BY vendor_id
      INTO TABLE @DATA(lt_vendor_risk).

    out->write( '===== VENDOR RISK ANALYSIS =====' ).

    LOOP AT lt_vendor_risk INTO DATA(ls_vendor).

      DATA lv_status TYPE string.

      lv_status = 'LOW'.

      IF ls_vendor-high_risk_count >= 2.
        lv_status = 'HIGH'.

      ELSEIF ls_vendor-high_risk_count = 1.
        lv_status = 'MEDIUM'.
      ENDIF.

      out->write( |Vendor ID: { ls_vendor-vendor_id }| ).
      out->write( |Total Invoices: { ls_vendor-total_invoices }| ).
      out->write( |High Risk Invoices: { ls_vendor-high_risk_count }| ).
      out->write( |Vendor Risk Status: { lv_status }| ).
      out->write( '-----------------------------' ).

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
