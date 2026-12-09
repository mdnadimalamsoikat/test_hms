/*
================================================================================
 File    : database/11_apex_support/17_lab_entry_requirements.sql
 Run As  : HMS_APP
 Purpose : Additive data support for the compact Page 50 lab entry form
 Notes   : Run before recompiling 02_pkg_lab.sql and importing f101_page_50.sql.
           Existing orders receive quantity 1 and a scheduled collection time.
================================================================================
*/
SET DEFINE OFF
PROMPT >>> Adding quantity and requested collection time to lab orders ...

DECLARE
    l_count PLS_INTEGER;
BEGIN
    SELECT COUNT(*)
      INTO l_count
      FROM USER_TAB_COLUMNS
     WHERE TABLE_NAME = 'HMS_INVESTIGATION_ORDER_DTL'
       AND COLUMN_NAME = 'QUANTITY';

    IF l_count = 0 THEN
        EXECUTE IMMEDIATE
            'ALTER TABLE HMS_INVESTIGATION_ORDER_DTL ADD (QUANTITY NUMBER(9,0) DEFAULT 1 NOT NULL)';
    END IF;

    SELECT COUNT(*)
      INTO l_count
      FROM USER_TAB_COLUMNS
     WHERE TABLE_NAME = 'HMS_INVESTIGATION_ORDER'
       AND COLUMN_NAME = 'REQUESTED_COLLECTION_AT';

    IF l_count = 0 THEN
        EXECUTE IMMEDIATE
            'ALTER TABLE HMS_INVESTIGATION_ORDER ADD (REQUESTED_COLLECTION_AT TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL)';
    END IF;

    SELECT COUNT(*)
      INTO l_count
      FROM USER_CONSTRAINTS
     WHERE TABLE_NAME = 'HMS_INVESTIGATION_ORDER_DTL'
       AND CONSTRAINT_NAME = 'CK_INVORDDTL_QUANTITY';

    IF l_count = 0 THEN
        EXECUTE IMMEDIATE
            'ALTER TABLE HMS_INVESTIGATION_ORDER_DTL ADD CONSTRAINT CK_INVORDDTL_QUANTITY CHECK (QUANTITY BETWEEN 1 AND 999)';
    END IF;
END;
/

COMMENT ON COLUMN HMS_INVESTIGATION_ORDER_DTL.QUANTITY IS
    'Whole-number quantity requested for this laboratory service; defaults to one';
COMMENT ON COLUMN HMS_INVESTIGATION_ORDER.REQUESTED_COLLECTION_AT IS
    'Requested specimen collection date/time entered on Page 50; not proof that a specimen was collected';

PROMPT >>> Page 50 order columns are ready.
