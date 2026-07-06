CLASS /eacm/cl_fill_company DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

protected section.
  PRIVATE SECTION.
    METHODS fill_comp_codes
      IMPORTING out TYPE REF TO if_oo_adt_classrun_out.

    METHODS fill_companies
      IMPORTING out TYPE REF TO if_oo_adt_classrun_out.

ENDCLASS.



CLASS /EACM/CL_FILL_COMPANY IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    fill_comp_codes( out ).
    fill_companies( out ).
    out->write( |Mock data load complete.| ).
  ENDMETHOD.


  METHOD fill_comp_codes.
    DATA lt_codes TYPE STANDARD TABLE OF /eacm/comp_code.

    " Check if data already exists
    SELECT COUNT(*) FROM /eacm/comp_code INTO @DATA(lv_count). "#EC CI_NOWHERE
    IF lv_count > 0.
      out->write( |/EACM/COMP_CODE already has { lv_count } entries - skipping.| ).
      RETURN.
    ENDIF.

    lt_codes = VALUE #(
      ( bukrs = '1000' butxt = 'Robert Bosch S.p.A.' )
      ( bukrs = '2000' butxt = 'Bosch Rexroth S.p.A.' )
      ( bukrs = '3000' butxt = 'Bosch Energy Italy' )
      ( bukrs = '4000' butxt = 'Bosch Automotive IT' )
      ( bukrs = '5000' butxt = 'Bosch Termotecnica' ) ).

    INSERT /eacm/comp_code FROM TABLE @lt_codes.

    out->write( |Inserted { lines( lt_codes ) } records into /EACM/COMP_CODE.| ).
  ENDMETHOD.


  METHOD fill_companies.
    DATA lt_companies TYPE STANDARD TABLE OF /eacm/company.

    " Check if data already exists
    SELECT COUNT(*) FROM /eacm/company INTO @DATA(lv_count). "#EC CI_NOWHERE
    IF lv_count > 0.
      out->write( |/EACM/COMPANY already has { lv_count } entries - skipping.| ).
      RETURN.
    ENDIF.

    DATA lv_timestamp TYPE timestampl.
    GET TIME STAMP FIELD lv_timestamp.
    DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    lt_companies = VALUE #(
      ( company_id  = 'CO00000001'
        sap_bukrs   = '1000'
        name        = 'Robert Bosch S.p.A.'
        name2       = 'Divisione Termotecnica'
        vat_number  = 'IT00720940157'
        tax_number  = '00720940157'
        country     = 'IT'
        city        = 'Milano'
        street      = 'Via M. A. Colonna 35'
        postal_code = '20149'
        sales_org   = '1000'
        currency    = 'EUR'
        status      = 'A'
        created_by  = lv_user  created_at  = lv_timestamp
        changed_by  = lv_user  changed_at  = lv_timestamp
        local_last_changed_at = lv_timestamp )
      ( company_id  = 'CO00000002'
        sap_bukrs   = '2000'
        name        = 'Bosch Rexroth S.p.A.'
        name2       = ''
        vat_number  = 'IT02098280962'
        tax_number  = '02098280962'
        country     = 'IT'
        city        = 'Cernusco sul Naviglio'
        street      = 'Via Salaino 13'
        postal_code = '20063'
        sales_org   = '2000'
        currency    = 'EUR'
        status      = 'A'
        created_by  = lv_user  created_at  = lv_timestamp
        changed_by  = lv_user  changed_at  = lv_timestamp
        local_last_changed_at = lv_timestamp )
      ( company_id  = 'CO00000003'
        sap_bukrs   = '3000'
        name        = 'Bosch Energy and Building Solutions Italy S.r.l.'
        name2       = ''
        vat_number  = 'IT12583520158'
        tax_number  = '12583520158'
        country     = 'IT'
        city        = 'Milano'
        street      = 'Viale Enrico Forlanini 23'
        postal_code = '20134'
        sales_org   = '3000'
        currency    = 'EUR'
        status      = 'A'
        created_by  = lv_user  created_at  = lv_timestamp
        changed_by  = lv_user  changed_at  = lv_timestamp
        local_last_changed_at = lv_timestamp )
      ( company_id  = 'CO00000004'
        sap_bukrs   = '4000'
        name        = 'Bosch Automotive Aftermarket Italia S.r.l.'
        name2       = 'Service Solutions'
        vat_number  = 'IT08931460963'
        tax_number  = '08931460963'
        country     = 'IT'
        city        = 'Torino'
        street      = 'Corso Romania 460'
        postal_code = '10156'
        sales_org   = '4000'
        currency    = 'EUR'
        status      = 'A'
        created_by  = lv_user  created_at  = lv_timestamp
        changed_by  = lv_user  changed_at  = lv_timestamp
        local_last_changed_at = lv_timestamp )
      ( company_id  = 'CO00000005'
        sap_bukrs   = '5000'
        name        = 'Bosch Termotecnica S.r.l.'
        name2       = 'ex Junkers'
        vat_number  = 'IT03702430968'
        tax_number  = '03702430968'
        country     = 'IT'
        city        = 'Quinto di Treviso'
        street      = 'Via Enrico Fermi 20'
        postal_code = '31055'
        sales_org   = '5000'
        currency    = 'EUR'
        status      = 'I'
        created_by  = lv_user  created_at  = lv_timestamp
        changed_by  = lv_user  changed_at  = lv_timestamp
        local_last_changed_at = lv_timestamp ) ).

    INSERT /eacm/company FROM TABLE @lt_companies.

    out->write( |Inserted { lines( lt_companies ) } records into /EACM/COMPANY.| ).
  ENDMETHOD.
ENDCLASS.
