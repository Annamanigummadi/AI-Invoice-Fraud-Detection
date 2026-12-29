CLASS zcl_duplicate_check DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_duplicate_check IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    SELECT vendor_id,
           amount,
           COUNT( * ) AS duplicate_count
      FROM zinvoice_data
      GROUP BY vendor_id, amount
      HAVING COUNT( * ) > 1
      INTO TABLE @DATA(lt_duplicates).

    out->write( '===== DUPLICATE INVOICE CHECK =====' ).

    IF lt_duplicates IS INITIAL.

      out->write( 'No duplicate transactions found.' ).

    ELSE.

      LOOP AT lt_duplicates INTO DATA(ls_duplicate).

        out->write(
          |Vendor ID: { ls_duplicate-vendor_id }| ).

        out->write(
          |Amount: { ls_duplicate-amount }| ).

        out->write(
          |Duplicate Count: { ls_duplicate-duplicate_count }| ).

        out->write( 'Suspicious transaction detected!' ).

      ENDLOOP.

    ENDIF.

  ENDMETHOD.

ENDCLASS.
