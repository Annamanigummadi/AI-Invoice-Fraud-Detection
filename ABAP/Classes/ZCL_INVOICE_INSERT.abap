CLASS zcl_invoice_insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_invoice_insert IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_invoices TYPE TABLE OF zinvoice_data.

    lt_invoices = VALUE #(

      ( client = sy-mandt
        invoice_id = 102
        vendor_id = 502
        amount = '25000.00'
        risk_level = 'LOW' )

      ( client = sy-mandt
        invoice_id = 103
        vendor_id = 503
        amount = '150000.00'
        risk_level = 'HIGH' )

      ( client = sy-mandt
        invoice_id = 104
        vendor_id = 504
        amount = '0.00'
        risk_level = 'INVALID' )

    ).

    INSERT zinvoice_data FROM TABLE @lt_invoices.

    IF sy-subrc = 0.
      out->write( 'Three invoice records inserted successfully!' ).
    ELSE.
      out->write( 'Insert failed. Check whether invoice IDs already exist.' ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
