CLASS zcl_invoice_analyzer DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_invoice_analyzer IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_invoices TYPE TABLE OF zinvoice_data.
    DATA ls_invoice  TYPE zinvoice_data.
    DATA lv_risk     TYPE string.

    SELECT *
      FROM zinvoice_data
      INTO TABLE @lt_invoices.

    LOOP AT lt_invoices INTO ls_invoice.

      IF ls_invoice-amount <= 0.
        lv_risk = 'INVALID'.
      ELSEIF ls_invoice-amount >= 100000.
        lv_risk = 'HIGH'.
      ELSEIF ls_invoice-amount >= 50000.
        lv_risk = 'MEDIUM'.
      ELSE.
        lv_risk = 'LOW'.
      ENDIF.

      UPDATE zinvoice_data
        SET risk_level = @lv_risk
        WHERE invoice_id = @ls_invoice-invoice_id.

      out->write(
        |Invoice { ls_invoice-invoice_id } - Risk: { lv_risk }| ).

    ENDLOOP.

    COMMIT WORK.

  ENDMETHOD.

ENDCLASS.
