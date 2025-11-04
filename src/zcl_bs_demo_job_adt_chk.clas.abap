CLASS zcl_bs_demo_job_adt_chk DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_apj_jt_check_20.
ENDCLASS.



CLASS ZCL_BS_DEMO_JOB_ADT_CHK IMPLEMENTATION.


  METHOD if_apj_jt_check_20~check_and_adjust.
    DATA(ld_country) = ct_value[ KEY param parameter_name = 'R_LAND' ]-low.
    DATA(lt_country) = FILTER #( ct_value USING KEY param WHERE parameter_name = CONV #( 'COUNTRY' ) ).

    IF ld_country = abap_true AND lt_country IS INITIAL.
      INSERT VALUE #( id = 'ZBS_DEMO_JTUTORIAL' type = 'E' number = '001' ) INTO TABLE et_msg.
    ELSE.
      ev_successful = abap_true.
    ENDIF.
  ENDMETHOD.


  METHOD if_apj_jt_check_20~initialize.
    TRY.
        ct_value[ KEY param parameter_name = 'TEXT' ]-low = 'Init with Event'.
      CATCH cx_sy_itab_line_not_found.
        INSERT VALUE #( parameter_name = 'TEXT' sign = 'I' option = 'EQ' low = 'Init with Event' ) INTO TABLE ct_value.
    ENDTRY.

    TRY.
        ct_value[ KEY param parameter_name = 'TEST' ]-low = abap_false.
      CATCH cx_sy_itab_line_not_found.
        INSERT VALUE #( parameter_name = 'TEST' sign = 'I' option = 'EQ' low = abap_false ) INTO TABLE ct_value.
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_jt_check_20~get_dynamic_properties.
    DATA(ls_radiobutton_text) = VALUE #( it_value[ KEY param parameter_name = 'R_TEXT' ] OPTIONAL ).

    IF ls_radiobutton_text-low = abap_false.
      INSERT VALUE #( job_parameter_name = 'TEXT' read_only_ind = abap_true ) INTO TABLE rts_dynamic_property.
    ELSE.
      INSERT VALUE #( job_parameter_name = 'TEXT' read_only_ind = abap_false ) INTO TABLE rts_dynamic_property.
    ENDIF.
  ENDMETHOD.


  METHOD if_apj_jt_check_20~check_authorizations.
    ev_successful = abap_true.

    IF iv_username = 'CB9980000011'.
      INSERT VALUE #( id = 'ZBS_DEMO_JTUTORIAL' type = 'E' number = '002' message_v1 = iv_username ) INTO TABLE et_msg.
      CLEAR ev_successful.
    ENDIF.
  ENDMETHOD.


  METHOD if_apj_jt_check_20~check_start_condition.
    IF is_schedule_info-periodic_granularity IS NOT INITIAL.
      INSERT VALUE #( id = 'ZBS_DEMO_JTUTORIAL' type = 'E' number = '003' ) INTO TABLE et_msg.
      ev_incorrect = abap_true.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
