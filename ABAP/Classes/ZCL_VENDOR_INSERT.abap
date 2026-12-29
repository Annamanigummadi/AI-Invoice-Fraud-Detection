CLASS zcl_vendor_insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.

CLASS zcl_vendor_insert IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_vendors TYPE TABLE OF zvendor_data.

    lt_vendors = VALUE #(
      ( client = sy-mandt
        vendor_id = 501
        vendor_name = 'ABC Technologies'
        city = 'Hyderabad'
        country = 'India' )

      ( client = sy-mandt
        vendor_id = 502
        vendor_name = 'Global Solutions'
        city = 'Bangalore'
        country = 'India' )

      ( client = sy-mandt
        vendor_id = 503
        vendor_name = 'Smart Systems'
        city = 'Chennai'
        country = 'India' )

      ( client = sy-mandt
        vendor_id = 504
        vendor_name = 'Future Enterprises'
        city = 'Pune'
        country = 'India' )
    ).

    INSERT zvendor_data FROM TABLE @lt_vendors.

    IF sy-subrc = 0.
      out->write( 'Four vendor records inserted successfully!' ).
    ELSE.
      out->write( 'Insert failed. Check whether vendor IDs already exist.' ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
