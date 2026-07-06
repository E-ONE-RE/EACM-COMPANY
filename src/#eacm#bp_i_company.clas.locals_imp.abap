CLASS lhc_company DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations
      FOR Company RESULT result.

    METHODS setcompanyid FOR DETERMINE ON SAVE
      IMPORTING keys FOR Company~SetCompanyID.

    METHODS validatesapcompanycode FOR VALIDATE ON SAVE
      IMPORTING keys FOR Company~ValidateSapCompanyCode.

    METHODS validatename FOR VALIDATE ON SAVE
      IMPORTING keys FOR Company~ValidateName.

    METHODS validatestatus FOR VALIDATE ON SAVE
      IMPORTING keys FOR Company~ValidateStatus.

    METHODS validatecountry FOR VALIDATE ON SAVE
      IMPORTING keys FOR Company~ValidateCountry.

ENDCLASS.

CLASS lhc_company IMPLEMENTATION.

  METHOD get_global_authorizations.
    " POC: permit all operations without authorization checks
    IF requested_authorizations-%create EQ if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%update EQ if_abap_behv=>mk-on.
      result-%update = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%delete EQ if_abap_behv=>mk-on.
      result-%delete = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD setcompanyid.
    READ ENTITIES OF /eacm/i_company IN LOCAL MODE
      ENTITY Company
        FIELDS ( CompanyID )
        WITH CORRESPONDING #( keys )
      RESULT DATA(companies).

    """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
    " TEST
    DATA updates TYPE TABLE FOR UPDATE /eacm/i_company.

    LOOP AT companies ASSIGNING FIELD-SYMBOL(<company>)
      WHERE CompanyID IS INITIAL.
      TRY.
          DATA(uuid_x16) = cl_system_uuid=>create_uuid_x16_static( ).
          " Convert first 4 bytes (8 hex chars) to string
          DATA(hex_string) = |{ uuid_x16 }|.
          DATA(company_id) = |CO{ substring( val = hex_string len = 8 ) }|.
        CATCH cx_uuid_error.
          company_id = |CO{ sy-datum+2(6) }{ sy-uzeit+2(4) }|.
      ENDTRY.

      APPEND VALUE #(
        %tky       = <company>-%tky
        CompanyID  = company_id
        %control-CompanyID = if_abap_behv=>mk-on
      ) TO updates.
    ENDLOOP.

    IF updates IS NOT INITIAL.
      MODIFY ENTITIES OF /eacm/i_company IN LOCAL MODE
        ENTITY Company
          UPDATE FIELDS ( CompanyID )
          WITH updates
        REPORTED DATA(reported_update).
    ENDIF.
  ENDMETHOD.

  METHOD validatesapcompanycode.
    READ ENTITIES OF /eacm/i_company IN LOCAL MODE
      ENTITY Company
        FIELDS ( SapCompanyCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(companies).

    LOOP AT companies ASSIGNING FIELD-SYMBOL(<company>).
      IF <company>-SapCompanyCode IS INITIAL.
        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
        APPEND VALUE #(
          %tky = <company>-%tky
          %state_area = 'VALIDATE_SAP_CC'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = 'SAP Company Code is required.' )
          %element-SapCompanyCode = if_abap_behv=>mk-on
        ) TO reported-company.
        CONTINUE.
      ENDIF.

      SELECT SINGLE bukrs FROM /eacm/comp_code
        WHERE bukrs = @<company>-SapCompanyCode
        INTO @DATA(found_bukrs).

      IF sy-subrc <> 0.
        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
        APPEND VALUE #(
          %tky = <company>-%tky
          %state_area = 'VALIDATE_SAP_CC'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = |SAP Company Code '{ <company>-SapCompanyCode }' is not valid.| )
          %element-SapCompanyCode = if_abap_behv=>mk-on
        ) TO reported-company.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validatename.
    READ ENTITIES OF /eacm/i_company IN LOCAL MODE
      ENTITY Company
        FIELDS ( Name )
        WITH CORRESPONDING #( keys )
      RESULT DATA(companies).

    LOOP AT companies ASSIGNING FIELD-SYMBOL(<company>).
      IF <company>-Name IS INITIAL.
        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
        APPEND VALUE #(
          %tky = <company>-%tky
          %state_area = 'VALIDATE_NAME'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = 'Company Name is required.' )
          %element-Name = if_abap_behv=>mk-on
        ) TO reported-company.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validatestatus.
    READ ENTITIES OF /eacm/i_company IN LOCAL MODE
      ENTITY Company
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(companies).

    LOOP AT companies ASSIGNING FIELD-SYMBOL(<company>).
      IF <company>-Status <> 'A' AND <company>-Status <> 'I'.
        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
        APPEND VALUE #(
          %tky = <company>-%tky
          %state_area = 'VALIDATE_STATUS'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = |Status must be 'A' (Active) or 'I' (Inactive).| )
          %element-Status = if_abap_behv=>mk-on
        ) TO reported-company.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validatecountry.
    READ ENTITIES OF /eacm/i_company IN LOCAL MODE
      ENTITY Company
        FIELDS ( Country )
        WITH CORRESPONDING #( keys )
      RESULT DATA(companies).

    LOOP AT companies ASSIGNING FIELD-SYMBOL(<company>).
      IF <company>-Country IS INITIAL.
        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
        APPEND VALUE #(
          %tky = <company>-%tky
          %state_area = 'VALIDATE_COUNTRY'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = 'Country is required.' )
          %element-Country = if_abap_behv=>mk-on
        ) TO reported-company.
        CONTINUE.
      ENDIF.

*      SELECT SINGLE FROM I_Country
*      FIELDS country
*        WHERE Country = @<company>-Country
*        INTO @DATA(found_country).
*      IF sy-subrc <> 0.
*        APPEND VALUE #( %tky = <company>-%tky ) TO failed-company.
*        APPEND VALUE #(
*          %tky = <company>-%tky
*          %state_area = 'VALIDATE_COUNTRY'
*          %msg = new_message_with_text(
*            severity = if_abap_behv_message=>severity-error
*            text     = |Country '{ <company>-Country }' is not valid.| )
*          %element-Country = if_abap_behv=>mk-on
*        ) TO reported-company.
*      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
