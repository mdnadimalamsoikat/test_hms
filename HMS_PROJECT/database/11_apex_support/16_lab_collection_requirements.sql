/*
================================================================================
 File    : database/11_apex_support/16_lab_collection_requirements.sql
 Run As  : HMS_APP
 Purpose : Store the expected primary specimen container per lab service
 Notes   : Idempotent column upgrade for existing schemas. Populate values only
           from the lab's approved collection SOP / kit instructions.
================================================================================
*/
SET DEFINE OFF
PROMPT >>> Adding the expected container field to HMS_SERVICE_MASTER ...

DECLARE
    l_count PLS_INTEGER;
BEGIN
    SELECT COUNT(*)
      INTO l_count
      FROM USER_TAB_COLUMNS
     WHERE TABLE_NAME = 'HMS_SERVICE_MASTER'
       AND COLUMN_NAME = 'SAMPLE_CONTAINER_TYPE';

    IF l_count = 0 THEN
        EXECUTE IMMEDIATE
            'ALTER TABLE HMS_SERVICE_MASTER ADD (SAMPLE_CONTAINER_TYPE VARCHAR2(50))';
    END IF;
END;
/

COMMENT ON COLUMN HMS_SERVICE_MASTER.SAMPLE_CONTAINER_TYPE IS
    'Expected primary specimen container/tube for this service; set from local lab SOP';

PROMPT >>> Done. Configure each service from the laboratory-approved SOP before use.
