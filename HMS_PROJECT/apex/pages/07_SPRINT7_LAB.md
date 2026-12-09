# SPRINT 7 — Laboratory (Page 50, 51, 54, 52, 53)

🎯 **Ei sprint e ki hobe:** Lab test order → sample → result → verify → report.

## Shuru-r age (check)
- [ ] Existing DB: run `11_apex_support/16_lab_collection_requirements.sql` before compiling the updated `02_pkg_lab.sql`; fresh `RUN_ALL.sql` now includes the column
- [ ] Configure `SAMPLE_TYPE` and `SAMPLE_CONTAINER_TYPE` for sample-required services from the lab-approved SOP/kit instructions
- [ ] DB: `02_pkg_lab.sql`, `03_apex_views.sql` run
- [ ] Sprint 3: Lab service + test parameter + reference range
- [ ] Sprint 5 (lab bill)
- [ ] Optional catalog expansion: `database/08_master_data/07_seed_common_lab_tests.sql` (names only; no prices/clinical ranges; inserted services start inactive until configured)

**Build order:** 50 → 51 → 511 → 54 → 52 → 53

**Protiti page e:** Create → Regions → Items → Buttons → DA → Process/Validation → ✅ Test. ✅ pass na hole porer page e jaben na.

> Guide er kono option screen e na pele → screenshot pathan, guide update kore dibo.

Flow: **Order (50)** → Bill/Pay (71) → **Sample (51)** → **Worklist (54)** → **Result (52)** → Verify → **Report (53)**
Package: `PKG_LAB` (11_apex_support/02_pkg_lab.sql). Item status: ORDERED → SAMPLE_COLLECTED → RESULT_ENTERED → VERIFIED.

---
## PAGE 50 — Lab Order Entry
Blank 50 ▸ Authorization AUTH_LAB_ADD.

**Workflow decision (important): one patient = one order header, and that order can contain many lab tests.** Use a searchable single-value Popup LOV `P50_TEST_PICK` plus a session-scoped APEX Collection `P50_LAB_CART` as the temporary basket. Selecting a test automatically adds it to the basket below; staff can remove a wrong choice before submitting. No order or bill is written until **Place Order**. The display label includes category, service code, and test name, so operators search by the prescription/test name instead of guessing a department. Each basket row becomes one `HMS_INVESTIGATION_ORDER_DTL` line. Ten waiting patients means ten separate carts/orders, never ten patients mixed into one.

**Current scope boundary:** Page 50 and Pages 51–53 currently implement the lab sample/result workflow. The database has RADIOLOGY service categories and a radiology table, but the checked-in `PKG_LAB` does not create radiology worklist rows and Page 51 treats pending lines as sample-collection work. So keep Page 50's selector limited to `CATEGORY_TYPE='LAB'` for now. X-Ray/USG/CT/ECG/Echo need their own scheduling/performance/report workflow before they are offered here; do not send them through the lab sample queue just because they appear in the service catalogue.

| Region | Span | Items |
|---|---|---|
| Patient | 12 | P50_PATIENT_ID (Popup, Required) + patient info · P50_IPD_STATUS (Display Only: active admission / OPD) · P50_ADMISSION_ID (Hidden; auto-set on patient selection) |
| Test Picker | 8 | P50_TEST_PICK **Popup LOV**, search by code/name; selecting a result auto-adds it to `P50_LAB_CART`. No category filter. |
| Order Info | 4 | P50_SOURCE (Radio `OPD,IPD,EMERGENCY,EXTERNAL`; auto `IPD` for a current admission, otherwise `OPD`; Emergency/External manual only when not admitted), P50_PRIORITY (pill ROUTINE/URGENT/STAT), P50_DOCTOR_ID (Popup VW_LOV_DOCTOR, "Referred by"), P50_NOTES (Textarea) |
| Test Basket | 12 | Start New Row = Yes; Classic Report Static ID `test_cart`, full width under the picker; each row has a Remove link. |
| Basket Summary | 12 | Classic Report Static ID `cart_summary`; shows test count and gross estimate. Add a Confirmed **Clear Basket** action. |
| Hidden | — | P50_ORDER_ID, P50_ORDER_NO, P50_BILL_ID |

### Auto-detect current IPD admission when patient is selected
`P50_ADMISSION_ID` is Hidden (not a manual Select List); `P50_IPD_STATUS` is Display Only. Create a Dynamic Action on `P50_PATIENT_ID` → Event **Change** → True Action **Execute Server-side Code**. Items to Submit: `P50_PATIENT_ID`. Items to Return: `P50_ADMISSION_ID,P50_SOURCE,P50_IPD_STATUS`.

```plsql
DECLARE
    l_count        PLS_INTEGER;
    l_admission_id HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;
    l_branch_id    HMS_IPD_ADMISSION.BRANCH_ID%TYPE;
BEGIN
    :P50_ADMISSION_ID := NULL;
    :P50_SOURCE := 'OPD';
    :P50_IPD_STATUS := 'No active admission — OPD';

    IF :P50_PATIENT_ID IS NOT NULL THEN
        SELECT COUNT(*), MAX(ADMISSION_ID), MAX(BRANCH_ID)
          INTO l_count, l_admission_id, l_branch_id
          FROM HMS_IPD_ADMISSION
         WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)
           AND IS_ACTIVE = 'Y'
           AND ADMISSION_STATUS IN ('ADMITTED', 'DISCHARGE_INITIATED');

        IF l_count > 1 THEN
            RAISE_APPLICATION_ERROR(-20057, 'Multiple current admissions found. Ask IPD staff to resolve the duplicate admission records.');
        ELSIF l_count = 1 THEN
            IF l_branch_id <> :G_BRANCH_ID THEN
                RAISE_APPLICATION_ERROR(-20058, 'This patient is admitted at another branch. Switch to that branch before ordering IPD tests.');
            END IF;
            :P50_ADMISSION_ID := TO_CHAR(l_admission_id);
            :P50_SOURCE := 'IPD';
            :P50_IPD_STATUS := 'IPD — active admission';
        END IF;
    END IF;
END;
```
The active-admission statuses are `ADMITTED` and `DISCHARGE_INITIATED`. So selecting an admitted patient automatically sets Source = `IPD` and binds the admission; a non-admitted patient defaults to `OPD`. Emergency/External can be chosen for a non-admitted patient. Place Order must reject an IPD order without the matching active admission, or a non-IPD order while an active admission exists. Do **not** auto-clear a non-empty basket when changing patients; the cart ownership check must continue to block mixed-patient orders.

`P50_TEST_PICK` Popup LOV settings: Display As **Modal Dialog**, Manual Entry **No**, Search as You Type **Yes**, Fetch on Search **Yes**, Search Match Type **Contains**, Minimum Characters `2`. No Cascading LOV Parent Items. LOV SQL (category/code/name are searchable; return value is SERVICE_ID):
```sql
SELECT c.CATEGORY_NAME || ' - ' || s.SERVICE_CODE || ' - ' || s.SERVICE_NAME AS D,
       s.SERVICE_ID AS R
  FROM HMS_SERVICE_MASTER s
  JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID
 WHERE s.IS_ACTIVE = 'Y'
   AND c.IS_ACTIVE = 'Y'
   AND s.REPORTING_SECTION IS NOT NULL
   AND c.CATEGORY_TYPE = 'LAB'
 ORDER BY c.DISPLAY_ORDER, s.SERVICE_NAME
```

### Auto-add selected LOV value to the basket
Create a Dynamic Action: Event **Change** on `P50_TEST_PICK` → True Action **Execute Server-side Code**. Items to Submit: `P50_TEST_PICK,P50_PATIENT_ID`; Items to Return: `P50_TEST_PICK` (the code clears the picker after adding). Then add True Actions **Refresh** for `test_cart` and `cart_summary`.
```plsql
DECLARE
    l_valid          NUMBER;
    l_duplicate      NUMBER;
    l_other_patient  NUMBER;
BEGIN
    IF :P50_TEST_PICK IS NOT NULL THEN
        IF :P50_PATIENT_ID IS NULL THEN
            RAISE_APPLICATION_ERROR(-20051, 'Select the patient before adding tests.');
        END IF;

        SELECT COUNT(*)
          INTO l_valid
          FROM HMS_SERVICE_MASTER s
          JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID
         WHERE s.SERVICE_ID = TO_NUMBER(:P50_TEST_PICK)
           AND s.IS_ACTIVE = 'Y'
           AND c.IS_ACTIVE = 'Y'
           AND s.REPORTING_SECTION IS NOT NULL
           AND c.CATEGORY_TYPE = 'LAB';
        IF l_valid = 0 THEN
            RAISE_APPLICATION_ERROR(-20052, 'This is not an active lab test.');
        END IF;

        IF NOT APEX_COLLECTION.COLLECTION_EXISTS('P50_LAB_CART') THEN
            APEX_COLLECTION.CREATE_COLLECTION('P50_LAB_CART');
        END IF;

        SELECT COUNT(*)
          INTO l_other_patient
          FROM APEX_COLLECTIONS
         WHERE COLLECTION_NAME = 'P50_LAB_CART'
           AND NVL(C002, '#') <> TO_CHAR(:P50_PATIENT_ID);
        IF l_other_patient > 0 THEN
            RAISE_APPLICATION_ERROR(-20053, 'Basket belongs to another patient. Clear it before changing patient.');
        END IF;

        SELECT COUNT(*)
          INTO l_duplicate
          FROM APEX_COLLECTIONS
         WHERE COLLECTION_NAME = 'P50_LAB_CART'
           AND C001 = TO_CHAR(:P50_TEST_PICK);
        IF l_duplicate = 0 THEN
            APEX_COLLECTION.ADD_MEMBER(
                p_collection_name => 'P50_LAB_CART',
                p_c001 => TO_CHAR(:P50_TEST_PICK),
                p_c002 => TO_CHAR(:P50_PATIENT_ID));
        END IF;
        :P50_TEST_PICK := NULL;
    END IF;
END;
```
`C001` stores SERVICE_ID; `C002` stores the patient ID so tests from different patients cannot be mixed. Selecting a duplicate is ignored rather than billed twice.

### Basket region — Classic Report (Static ID `test_cart`)
```sql
SELECT c.SEQ_ID AS REMOVE_ID,
       p.MRN AS CART_MRN,
       CASE WHEN TO_NUMBER(c.C002) = :P50_PATIENT_ID THEN 'Current patient'
            ELSE 'Different patient — clear basket' END AS CART_OWNER_STATUS,
       cat.CATEGORY_NAME,
       s.SERVICE_CODE,
       s.SERVICE_NAME,
       CASE WHEN s.SAMPLE_REQUIRED = 'Y' THEN NVL(s.SAMPLE_TYPE, 'Specimen setup needed')
            ELSE 'No specimen' END AS SPECIMEN,
       CASE WHEN s.SAMPLE_REQUIRED = 'Y' THEN NVL(s.SAMPLE_CONTAINER_TYPE, 'Tube setup needed')
            ELSE 'N/A' END AS TUBE,
       s.TURN_AROUND_TIME AS TAT,
       FN_GET_SERVICE_RATE(
           s.SERVICE_ID, :G_BRANCH_ID, NVL(p.PATIENT_CATEGORY, 'GENERAL'),
           CASE WHEN :P50_PRIORITY = 'STAT' OR :P50_SOURCE = 'EMERGENCY'
                THEN 'Y' ELSE 'N' END) AS UNIT_RATE
  FROM APEX_COLLECTIONS c
  JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)
  JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID
  JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)
 WHERE c.COLLECTION_NAME = 'P50_LAB_CART'
 ORDER BY c.SEQ_ID
```
Set Page Items to Submit: `P50_PATIENT_ID,P50_SOURCE,P50_PRIORITY`. On `REMOVE_ID`, set Link Text = `Remove` and Target = `javascript:removeLabCartItem(#REMOVE_ID#);`.

### Basket summary (Classic Report, Static ID `cart_summary`)
```sql
SELECT COUNT(*) AS TEST_COUNT,
       NVL(SUM(FN_GET_SERVICE_RATE(
           s.SERVICE_ID, :G_BRANCH_ID, NVL(p.PATIENT_CATEGORY, 'GENERAL'),
           CASE WHEN :P50_PRIORITY = 'STAT' OR :P50_SOURCE = 'EMERGENCY'
                THEN 'Y' ELSE 'N' END)), 0) AS GROSS_ESTIMATE
  FROM APEX_COLLECTIONS c
  JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)
  JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)
 WHERE c.COLLECTION_NAME = 'P50_LAB_CART'
```
Set Page Items to Submit: `P50_SOURCE,P50_PRIORITY`. Refresh both basket regions after adding/removing a test or changing patient/source/priority. The cart-owner column warns if the selected patient differs from the patient already in the basket.

### Remove / clear before Place Order
Page-level JavaScript:
```javascript
function removeLabCartItem(seqId) {
  apex.message.confirm('Remove this test from the basket?', function (ok) {
    if (!ok) return;
    apex.server.process('REMOVE_LAB_CART', { x01: seqId }, {
      dataType: 'json',
      success: function () {
        apex.region('test_cart').refresh();
        apex.region('cart_summary').refresh();
      }
    });
  });
}
```
Create Page 50 Ajax Callback `REMOVE_LAB_CART`:
```plsql
DECLARE
    l_seq_id NUMBER := TO_NUMBER(APEX_APPLICATION.G_X01);
    l_exists NUMBER;
BEGIN
    SELECT COUNT(*) INTO l_exists
      FROM APEX_COLLECTIONS
     WHERE COLLECTION_NAME = 'P50_LAB_CART'
       AND SEQ_ID = l_seq_id;
    IF l_exists = 1 THEN
        APEX_COLLECTION.DELETE_MEMBER('P50_LAB_CART', l_seq_id);
    END IF;
    APEX_JSON.OPEN_OBJECT;
    APEX_JSON.WRITE('ok', 'Y');
    APEX_JSON.CLOSE_OBJECT;
END;
```
Add a Confirmed **Clear Basket** button. Its Dynamic Action → Execute Server-side Code:
```plsql
BEGIN
    IF APEX_COLLECTION.COLLECTION_EXISTS('P50_LAB_CART') THEN
        APEX_COLLECTION.TRUNCATE_COLLECTION('P50_LAB_CART');
    END IF;
END;
```
Then refresh `test_cart` and `cart_summary`. To change a test, Remove it and choose the replacement from `P50_TEST_PICK`; rates are recalculated, not manually edited.

### Place Order process
Keep the admission/source check server-side as well as in the selection Dynamic Action, so stale or tampered item values cannot route an inpatient order to the OPD bill.
```plsql
DECLARE
    l_no                 VARCHAR2(30);
    l_count              NUMBER;
    l_other_patient      NUMBER;
    l_ipd_count          PLS_INTEGER;
    l_ipd_admission_id   HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;
    l_ipd_branch_id      HMS_IPD_ADMISSION.BRANCH_ID%TYPE;
BEGIN
    IF :P50_PATIENT_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(-20054, 'Select a patient first.');
    END IF;

    SELECT COUNT(*), MAX(ADMISSION_ID), MAX(BRANCH_ID)
      INTO l_ipd_count, l_ipd_admission_id, l_ipd_branch_id
      FROM HMS_IPD_ADMISSION
     WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)
       AND IS_ACTIVE = 'Y'
       AND ADMISSION_STATUS IN ('ADMITTED', 'DISCHARGE_INITIATED');

    IF l_ipd_count > 1 THEN
        RAISE_APPLICATION_ERROR(-20057, 'Multiple current admissions found. Ask IPD staff to resolve the duplicate admission records.');
    ELSIF l_ipd_count = 1 THEN
        IF l_ipd_branch_id <> :G_BRANCH_ID THEN
            RAISE_APPLICATION_ERROR(-20058, 'This patient is admitted at another branch. Switch to that branch before ordering IPD tests.');
        ELSIF :P50_SOURCE <> 'IPD'
           OR NVL(TO_NUMBER(:P50_ADMISSION_ID), -1) <> l_ipd_admission_id THEN
            RAISE_APPLICATION_ERROR(-20059, 'Patient has an active IPD admission. Reselect the patient to load it and keep Source = IPD.');
        END IF;
    ELSIF :P50_SOURCE = 'IPD' OR :P50_ADMISSION_ID IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(-20060, 'No active IPD admission exists for this patient. Reselect the patient and choose OPD, Emergency, or External.');
    END IF;

    SELECT COUNT(*) INTO l_count
      FROM APEX_COLLECTIONS
     WHERE COLLECTION_NAME = 'P50_LAB_CART';
    IF l_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20055, 'Add at least one test to the basket.');
    END IF;

    SELECT COUNT(*) INTO l_other_patient
      FROM APEX_COLLECTIONS
     WHERE COLLECTION_NAME = 'P50_LAB_CART'
       AND NVL(C002, '#') <> TO_CHAR(:P50_PATIENT_ID);
    IF l_other_patient > 0 THEN
        RAISE_APPLICATION_ERROR(-20056, 'Basket belongs to another patient. Clear it first.');
    END IF;

    :P50_ORDER_ID := PKG_LAB.create_order(
        :G_BRANCH_ID, :P50_PATIENT_ID, :P50_SOURCE, NULL, :P50_ADMISSION_ID,
        :P50_DOCTOR_ID, :P50_PRIORITY, :P50_NOTES, l_no);

    FOR r IN (
        SELECT TO_NUMBER(C001) AS SERVICE_ID
          FROM APEX_COLLECTIONS
         WHERE COLLECTION_NAME = 'P50_LAB_CART'
         ORDER BY SEQ_ID
    ) LOOP
        PKG_LAB.add_test(:P50_ORDER_ID, r.SERVICE_ID);
    END LOOP;

    :P50_ORDER_NO := l_no;
    IF :P50_ADMISSION_ID IS NULL THEN
        SELECT MAX(BILL_ID) INTO :P50_BILL_ID
          FROM HMS_BILLING
         WHERE BILL_TYPE = 'LAB' AND REMARKS = l_no;
    END IF;
    APEX_COLLECTION.TRUNCATE_COLLECTION('P50_LAB_CART');
END;
```
Button **Place Order** validation: `P50_PATIENT_ID` required; basket must contain at least one test. Branch: OPD/Emergency/External → Page 71 (`P71_BILL_ID=&P50_BILL_ID.`); IPD → Page 43.

**Tube/specimen behavior:** after running `16_lab_collection_requirements.sql` on an existing DB and entering the lab-approved `SAMPLE_TYPE` + `SAMPLE_CONTAINER_TYPE` on each service (Page 921), the basket displays the specimen and expected tube automatically. The updated `PKG_LAB.collect_sample` also copies that configured container into `HMS_LAB_SAMPLE.CONTAINER_TYPE`. The tube is collection metadata, not another test/bill line unless the centre's tariff explicitly charges for it. Do not guess tube colors or requirements; use the lab SOP/kit instructions. One limitation remains: collection currently creates a sample row per test detail. If several tests share one physical tube, grouping them under one sample/barcode needs a separate sample-to-test mapping and package change.

**Busy reception flow:** select patient → search a test by code/name in Popup LOV → selected test appears in basket → repeat for all prescribed lab tests → review each line, estimate, and specimen setup → Remove/reselect any mistake → Place Order and handle that patient's bill → clear/new basket for the next patient. One order per patient.
### Tariff and discount boundaries
- The selected-test preview, gross estimate, and `PKG_LAB.add_test` use `FN_GET_SERVICE_RATE`: active branch + patient-category tariff for today's effective date, otherwise the service's base/emergency charge. The estimate is **gross before discount**.
- `HMS_SERVICE_CHARGE.DISCOUNT_PERCENT` exists in the schema, but the checked-in rate function and lab-order package do not apply it. Do not show or promise it as an automatic discount yet. The lab order passes zero item discount to billing; Page 71's existing billing guide has item and header discount controls.
- Page 71 places item discount entry under `AUTH_BILLING_ADD`; header discount is under `AUTH_BILLING_APPROVE` with reason. In this repository, `PKG_BILLING.apply_discount` checks for a reason/approver value and caps the amount at gross, but it does not itself prove the approver has the permission or enforce the seeded `MAX_DISCOUNT_PCT` threshold. If policy requires approval for *every* line discount, add a server-side authorization check before production.
- `PATIENT_CATEGORY='CORPORATE'` can select a generic corporate tariff row. The checked-in flow does not resolve an employer-specific contract or automatically consume `HMS_INSURANCE_COMPANY.DISCOUNT_PERCENT`; keep agreed company rates/coverage separate until that billing integration is built. `P50_DOCTOR_ID` is only the referring doctor—doctor commission is not a patient discount.

**Suggested Bangladesh-oriented workflow (hospital SOP/contract decides; this is not a national fixed-percentage rule):**
1. Maintain the approved BDT tariff by service, branch and effective date. Use a department-wide discount only when the written schedule truly covers every service in that department; otherwise configure the individual service/item.
2. Record an ad-hoc patient discount on the bill line/header with a reason. Separate who requests it from who approves it; the billing/admin approver should be authorized in APEX and that permission should be checked server-side.
3. Keep the doctor as referrer/requester, not the discount authority by default. Any doctor-specific commission belongs in the commission workflow, not as a patient-price reduction.
4. For a corporate client, use a generic `CORPORATE` category only when the same terms apply to all such patients. For client-specific rates, use the signed contract and identify the actual company/coverage; the current lab flow does not implement that mapping yet.

---
## PAGE 51 — Sample Collection
Interactive Report 51, Static ID `samples`:
```sql
SELECT ORDER_DTL_ID, ORDER_NO, ORDER_DATE, PRIORITY, MRN, PATIENT_NAME, SERVICE_NAME,
       REPORTING_SECTION, PENDING_HOURS, NULL COLLECT
  FROM VW_LAB_PENDING
 WHERE BRANCH_ID = :G_BRANCH_ID AND ITEM_STATUS = 'ORDERED'
```
- PRIORITY STAT/URGENT → red/orange highlight · sort PRIORITY, ORDER_DATE
- Column COLLECT ▸ Type **Link** ▸ Link Text `<span class="t-Button t-Button--hot t-Button--small">Collect</span>` ▸ Target URL `javascript:collect(#ORDER_DTL_ID#);`
- Hidden item P51_DTL_ID · Page ▸ Function and Global Variable Declaration:
```javascript
function collect(id){
  apex.server.process('COLLECT',{x01:id},{success:function(d){
     apex.message.showPageSuccess('Sample no: '+d.sample_no);
     apex.region('samples').refresh();
     window.open(d.label_url,'_blank');   // label print
  }});
}
```
- Ajax Callback **COLLECT**:
```plsql
DECLARE l_no VARCHAR2(30);
BEGIN
  l_no := PKG_LAB.collect_sample(TO_NUMBER(APEX_APPLICATION.G_X01));
  APEX_JSON.open_object;
  APEX_JSON.write('sample_no', l_no);
  APEX_JSON.write('label_url', APEX_PAGE.GET_URL(p_page=>511, p_items=>'P511_SAMPLE_NO', p_values=>l_no));
  APEX_JSON.close_object;
END;
```
- **Page 511 Sample Label** (Minimal): Static text big `&P511_SAMPLE_NO.` + patient name + test + date; CSS `@page{size:50mm 25mm;margin:1mm}`, auto `window.print()`. (Barcode: `JsBarcode` library static file upload korle `<svg id="bc">` → `JsBarcode('#bc','&P511_SAMPLE_NO.')` — optional)
Authorization AUTH_LAB.

## PAGE 54 — Lab Worklist
Faceted Search 54 on `VW_LAB_PENDING WHERE BRANCH_ID=:G_BRANCH_ID` (sob pending status). Facets: REPORTING_SECTION, ITEM_STATUS, PRIORITY, ORDER_DATE. Results Classic/Cards: link → 52 `P52_DTL_ID=#ORDER_DTL_ID#`. PENDING_HOURS > TAT → red.

---
## PAGE 52 — Result Entry ⭐
Blank 52 ▸ P52_DTL_ID (checksum).
**Banner** Value pairs: `SELECT o.ORDER_NO, d.SERVICE_NAME, TRIM(p.FIRST_NAME||' '||p.LAST_NAME) patient, p.GENDER, FN_CALCULATE_AGE(p.DATE_OF_BIRTH) age, d.ITEM_STATUS FROM HMS_INVESTIGATION_ORDER_DTL d JOIN HMS_INVESTIGATION_ORDER o ON o.ORDER_ID=d.ORDER_ID JOIN HMS_PATIENT p ON p.PATIENT_ID=o.PATIENT_ID WHERE d.ORDER_DTL_ID=:P52_DTL_ID`
**Results IG** (Static ID `res_ig`):
```sql
SELECT ORDER_DTL_ID, PARAMETER_ID, GROUP_NAME, PARAMETER_NAME, RESULT_VALUE, UNIT,
       REFERENCE_RANGE, RESULT_FLAG, RESULT_STATUS, DISPLAY_ORDER
  FROM VW_LAB_RESULT_ENTRY WHERE ORDER_DTL_ID = :P52_DTL_ID
 ORDER BY DISPLAY_ORDER
```
| IG setting | Value |
|---|---|
| Attributes ▸ Edit | Enabled, Allowed Operations **Update Row** only |
| Primary Key | ORDER_DTL_ID + PARAMETER_ID (both columns ▸ Source ▸ Primary Key Yes) |
| Editable column | **RESULT_VALUE** only (baki gula Type Display Only) |
| RESULT_FLAG | Display Only, CSS: Column ▸ Appearance ▸ CSS Classes? → HTML Expression `<b class="flag-&RESULT_FLAG.">&RESULT_FLAG.</b>` |
| GROUP_NAME | Control Break (IG ▸ Actions ▸ Format ▸ Control Break, save default) |
| Toolbar | Save button ON, Add Row OFF |
Save process (auto created *Interactive Grid - Automatic Row Processing*) ▸ Target Type **PL/SQL Code**:
```plsql
PKG_LAB.save_result(:ORDER_DTL_ID, :PARAMETER_ID, :RESULT_VALUE);
```
Page CSS: `.flag-H,.flag-HH{color:#c62828}.flag-L,.flag-LL{color:#1565c0}.flag-HH,.flag-LL{background:#ffebee;padding:0 4px}`
Keyboard: IG te Enter = next row (built-in in edit mode).
Buttons:
| Button | Auth | Action |
|---|---|---|
| SAVE (IG toolbar) | AUTH_LAB | save → flags recompute; refresh IG after save (DA *Save [Interactive Grid]* event → Refresh) |
| VERIFY (Hot, fa-check-circle, confirm) | **AUTH_LAB_APPROVE** | Process `PKG_LAB.verify_test(:P52_DTL_ID);` → branch 54 |
| PREVIEW | – | → 53 new window |
Critical value (HH/LL) thakle: DA page load → `apex.message.alert('CRITICAL value ache! Doctor ke inform korun.')` (Condition: EXISTS HH/LL).

## PAGE 53 — Lab Report Print
Minimal template, P53_ORDER_ID (ba P53_DTL_ID). **Dynamic Content** region (PL/SQL Function Body returning a CLOB — Page 23 er moto `w()` + `RETURN l_html`):
- Header hospital + `LABORATORY REPORT`
- Patient block: name, age/sex, MRN, order no, ref. doctor, sample no, collection time, report time
- Per test (only VERIFIED): test name heading → table Parameter · Result · Unit · Reference Range, flag H/L bold red
- Footer: "Verified by" + employee name (VERIFIED_BY), pathologist signature line, "*** End of Report ***"
- Watermark `DRAFT` if not verified (CSS position fixed, opacity .1) — (shudhu verified print allow korle condition)
A4 CSS; PRINT button.

## Sprint 7 checklist
- [ ] Order (OPD) → LAB bill → payment · IPD order → IPD bill
- [ ] Collect → sample no + label
- [ ] Result → flag auto (range setup Sprint 3 e) → verify → report
- [ ] Dashboard Lab Pending card kome
- [ ] Export + commit

## Problem hole (quick fix)
| Problem | Fix |
|---|---|
| PKG_LAB must be declared | `02_pkg_lab.sql` HMS_APP e run |
| Flag H/L ashe na | Reference range setup nai (Sprint 3) |
