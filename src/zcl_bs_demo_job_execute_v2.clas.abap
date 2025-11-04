CLASS zcl_bs_demo_job_execute_v2 DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_apj_rt_run.

    "TYPES tt_r_range TYPE RANGE OF zbs_demo_job_system.

    DATA md_user     TYPE syuname.
    "DATA mt_system TYPE tt_r_range.
    DATA md_test     TYPE abap_boolean.
    DATA md_edate    TYPE d.
    DATA md_etime    TYPE t.
    DATA md_radio_de TYPE abap_boolean.
    DATA md_radio_en TYPE abap_boolean.
    DATA md_radio_fr TYPE abap_boolean.
    DATA md_country TYPE string.
ENDCLASS.



CLASS ZCL_BS_DEMO_JOB_EXECUTE_V2 IMPLEMENTATION.


  METHOD if_apj_rt_run~execute.

    DATA: ls_log TYPE ztab_background.

    " Fill runtime data
    ls_log-job_id     = cl_system_uuid=>create_uuid_x16_static( ).
    ls_log-username   = sy-uname.
    ls_log-exec_date  = sy-datum.
    ls_log-exec_time  = sy-uzeit.
    ls_log-radio_de   = md_radio_de.
    ls_log-radio_en   = md_radio_en.
    ls_log-radio_fr   = md_radio_fr.
    ls_log-country = md_country.
    GET TIME STAMP FIELD ls_log-created_at.

    " Insert record
    INSERT ZTAB_BACKGROUND FROM @ls_log.

    IF sy-subrc = 0.
*      WRITE: / 'Log entry successfully inserted into ZBS_DEMO_JOB_LOG'.
    ELSE.
*      WRITE: / 'Error inserting entry into ZBS_DEMO_JOB_LOG'.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
