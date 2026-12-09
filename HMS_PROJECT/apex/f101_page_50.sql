prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.0'
,p_default_workspace_id=>1467209483094092
,p_default_application_id=>101
,p_default_id_offset=>0
,p_default_owner=>'HMS_APP'
);
end;
/

prompt APPLICATION 101 - Hospital Management System
--
-- Application Export:
--   Application:     101
--   Name:            Hospital Management System
--   Exported By:     HMS
--   Flashback:       0
--   Export Type:     Page Export
--   Manifest
--     PAGE: 50
--   Manifest End
--   Version:         24.2.0
--   Instance ID:     743366812552146
--

begin
null;
end;
/
prompt --application/pages/delete_00050
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>50);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Lab Order Entry'
,p_alias=>'LAB-ORDER-ENTRY'
,p_step_title=>'Lab Order Entry'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function labMoney(value) {',
'  var amount = Number(value || 0);',
'  if (!Number.isFinite(amount)) amount = 0;',
'  return amount.toLocaleString(''en-US'', { minimumFractionDigits: 2, maximumFractionDigits: 2 });',
'}',
'function labItemNumber(name) {',
'  var raw = String(apex.item(name).getValue() || ''0'').replace(/,/g, '''').trim();',
'  var value = Number(raw);',
'  return Number.isFinite(value) ? value : 0;',
'}',
'function labAjaxErrorText(xhr, fallback) {',
'  var body = String(xhr && xhr.responseText || '''');',
'  var match = body.match(/ORA-\d{5}:[^<\r\n]+/);',
'  return match ? match[0].replace(/\s+/g, '' '').trim().slice(0, 240) : fallback;',
'}',
'function labRegionBody(regionId) {',
'  var region = document.getElementById(regionId);',
'  return region && region.querySelector(''.t-Region-body'');',
'}',
'function labCreateGrid(regionId, className) {',
'  var body = labRegionBody(regionId);',
'  if (!body) return null;',
'  var grid = body.querySelector(''.'' + className);',
'  if (!grid) {',
'    grid = document.createElement(''div'');',
'    grid.className = className;',
'    body.insertBefore(grid, body.firstChild);',
'  }',
'  return grid;',
'}',
'function labMoveField(regionId, grid, name, span, fieldClass) {',
'  var body = labRegionBody(regionId);',
'  var control = document.getElementById(name);',
'  var field = document.getElementById(name + ''_CONTAINER'');',
'  if (!field && control) field = control.closest(''.t-Form-fieldContainer'');',
'  if (!field && name === ''ADD_TEST'') field = control;',
'  if (!body || !grid || !field) return null;',
'  var node = field;',
'  var col = field.closest(''.col'');',
'  if (col && body.contains(col)) {',
'    var fieldContainers = col.querySelectorAll(''.t-Form-fieldContainer'');',
'    if (fieldContainers.length === 1 && fieldContainers[0] === field) node = col;',
'  }',
'  if (grid.contains(node)) {',
'    node.style.gridColumn = ''span '' + span;',
'    return node;',
'  }',
'  grid.appendChild(node);',
'  node.classList.add(''hms-lab-grid-cell'');',
'  if (fieldClass) node.classList.add(fieldClass);',
'  node.style.gridColumn = ''span '' + span;',
'  return node;',
'}',
'function labAlignPatientRegions() {',
'  var patient = document.getElementById(''patient_order'');',
'  var snapshot = document.getElementById(''patient_snapshot'');',
'  var patientCol = patient && patient.closest(''.col'');',
'  var snapshotCol = snapshot && snapshot.closest(''.col'');',
'  if (!patientCol || !snapshotCol || patientCol === snapshotCol) return;',
'  var row = patientCol.closest(''.row'');',
'  var oldRow = snapshotCol.closest(''.row'');',
'  if (!row) return;',
'  if (oldRow !== row) row.appendChild(snapshotCol);',
'  row.classList.add(''hms-patient-summary-row'');',
'  row.style.display = ''grid'';',
'  row.style.gridTemplateColumns = ''minmax(280px, 4fr) minmax(0, 8fr)'';',
'  row.style.gap = ''10px'';',
'  row.style.alignItems = ''stretch'';',
'  [patientCol, snapshotCol].forEach(function (cell, index) {',
'    cell.classList.add(index === 0 ? ''hms-patient-cell'' : ''hms-snapshot-cell'');',
'    cell.style.width = ''auto'';',
'    cell.style.maxWidth = ''none'';',
'    cell.style.flex = ''initial'';',
'    cell.style.float = ''none'';',
'    cell.style.margin = ''0'';',
'    cell.style.gridColumn = String(index + 1);',
'  });',
'  if (oldRow && oldRow !== row && oldRow.classList.contains(''row'') && !oldRow.querySelector(''.col'')) {',
'    oldRow.remove();',
'  }',
'}',
'function labTestDetailsContainer() {',
'  var control = document.getElementById(''P50_TEST_DETAILS'');',
'  return control && (control.closest(''.hms-test-details'') || control.closest(''.t-Form-fieldContainer''));',
'}',
'function labSetTestEntryAvailable() {',
'  var patient = String(apex.item(''P50_PATIENT_ID'').getValue() || '''').trim();',
'  var ready = /^[0-9]+$/.test(patient);',
'  [''P50_TEST_PICK'', ''P50_QUANTITY''].forEach(function (name) {',
'    var item = apex.item(name);',
'    if (!item) return;',
'    if (ready && typeof item.enable === ''function'') item.enable();',
'    if (!ready && typeof item.disable === ''function'') item.disable();',
'  });',
'  var button = document.getElementById(''ADD_TEST'');',
'  if (button) {',
'    button.disabled = !ready;',
'    button.setAttribute(''aria-disabled'', ready ? ''false'' : ''true'');',
'  }',
'  var hint = document.getElementById(''lab_patient_hint'');',
'  if (hint) hint.hidden = ready;',
'}',
'function initializeLabOrderLayout() {',
'  labAlignPatientRegions();',
'',
'  var orderGrid = labCreateGrid(''order_details'', ''hms-order-fields'');',
'  labMoveField(''order_details'', orderGrid, ''P50_SOURCE'', 4, ''hms-field-source'');',
'  labMoveField(''order_details'', orderGrid, ''P50_PRIORITY'', 3, ''hms-field-priority'');',
'  labMoveField(''order_details'', orderGrid, ''P50_DOCTOR_ID'', 3, ''hms-field-doctor'');',
'  labMoveField(''order_details'', orderGrid, ''P50_COLLECTION_AT'', 2, ''hms-field-collection'');',
'  labMoveField(''order_details'', orderGrid, ''P50_NOTES'', 12, ''hms-field-notes'');',
'',
'  var testGrid = labCreateGrid(''test_catalog'', ''hms-test-fields'');',
'  var hint = document.getElementById(''lab_patient_hint'');',
'  if (hint && testGrid) testGrid.parentNode.insertBefore(hint, testGrid);',
'  labMoveField(''test_catalog'', testGrid, ''P50_TEST_PICK'', 7, ''hms-field-test'');',
'  labMoveField(''test_catalog'', testGrid, ''P50_QUANTITY'', 2, ''hms-field-quantity'');',
'  labMoveField(''test_catalog'', testGrid, ''ADD_TEST'', 3, ''hms-field-add'');',
'  labMoveField(''test_catalog'', testGrid, ''P50_TEST_DETAILS'', 12, ''hms-test-details'');',
'',
'  var summaryGrid = labCreateGrid(''order_summary'', ''hms-summary-fields'');',
'  var summaryBody = labRegionBody(''order_summary'');',
'  var kpis = summaryBody && summaryBody.querySelector(''.hms-kpi-row'');',
'  if (kpis && summaryGrid) {',
'    summaryGrid.insertBefore(kpis, summaryGrid.firstChild);',
'    kpis.style.gridColumn = ''1 / -1'';',
'  }',
'  labMoveField(''order_summary'', summaryGrid, ''P50_DISCOUNT_AMOUNT'', 6, ''hms-field-discount'');',
'  labMoveField(''order_summary'', summaryGrid, ''P50_PAID_AMOUNT'', 6, ''hms-field-paid'');',
'  labMoveField(''order_summary'', summaryGrid, ''P50_DISCOUNT_REASON'', 12, ''hms-field-discount-reason'');',
'  labMoveField(''order_summary'', summaryGrid, ''P50_PAYMENT_MODE'', 12, ''hms-field-payment'');',
'',
'  var detail = labTestDetailsContainer();',
'  if (detail) detail.hidden = !String(apex.item(''P50_TEST_DETAILS'').getValue() || '''').trim();',
'}',
'function applyLabOrderTotals(data) {',
'  if (!data || data.ok !== ''Y'') {',
'    if (data && data.message) apex.message.showErrors([{',
'      type: ''error'', location: ''page'', message: data.message, unsafe: false',
'    }]);',
'    return;',
'  }',
'  var values = {',
'    tests: String(data.test_count || 0),',
'    gross: labMoney(data.gross || 0),',
'    discount: labMoney(data.discount || 0),',
'    net: labMoney(data.net || 0),',
'    paid: labMoney(data.paid || 0),',
'    due: labMoney(data.due || 0)',
'  };',
'  Object.keys(values).forEach(function (key) {',
'    var node = document.querySelector(''[data-lab-total="'' + key + ''"]'');',
'    if (node) node.textContent = values[key];',
'  });',
'}',
'function refreshLabOrderWorkspace() {',
'  labSetTestEntryAvailable();',
'  var region = apex.region(''order_lines'');',
'  if (region) region.refresh();',
'  apex.server.process(''GET_LAB_ORDER_TOTALS'', {',
'    pageItems: ''#P50_PATIENT_ID,#P50_SOURCE,#P50_PRIORITY,#P50_DISCOUNT_AMOUNT,#P50_PAID_AMOUNT,#P50_PAYMENT_MODE''',
'  }, {',
'    dataType: ''json'',',
'    success: applyLabOrderTotals,',
'    error: function (jqXHR) { apex.message.alert(labAjaxErrorText(jqXHR, ''Could not refresh the lab totals. Please try again.'')); }',
'  });',
'}',
'function clearSelectedLabTest() {',
'  [''P50_TEST_PICK'', ''P50_TEST_DETAILS''].forEach(function (name) {',
'    if (apex.item(name)) apex.item(name).setValue('''');',
'  });',
'  var detail = labTestDetailsContainer();',
'  if (detail) detail.hidden = true;',
'}',
'function loadSelectedLabTest() {',
'  if (!String(apex.item(''P50_PATIENT_ID'').getValue() || '''').trim()) {',
'    apex.message.alert(''Select a patient before choosing a laboratory test.'');',
'    apex.item(''P50_PATIENT_ID'').setFocus();',
'    clearSelectedLabTest();',
'    return;',
'  }',
'  var serviceId = String(apex.item(''P50_TEST_PICK'').getValue() || '''').trim();',
'  if (!serviceId) {',
'    apex.item(''P50_TEST_DETAILS'').setValue('''');',
'    var detail = labTestDetailsContainer();',
'    if (detail) detail.hidden = true;',
'    return;',
'  }',
'  if (!/^[0-9]+$/.test(serviceId)) {',
'    apex.message.alert(''Please select an active lab test from the list.'');',
'    clearSelectedLabTest();',
'    return;',
'  }',
'  apex.server.process(''GET_LAB_TEST_DETAILS'', {',
'    x01: serviceId,',
'    pageItems: ''#P50_PATIENT_ID,#P50_SOURCE,#P50_PRIORITY''',
'  }, {',
'    dataType: ''json'',',
'    success: function (data) {',
'      if (!data || data.ok !== ''Y'') {',
'        apex.message.alert((data && data.message) || ''Could not load the selected lab test.'');',
'        clearSelectedLabTest();',
'        return;',
'      }',
'      apex.item(''P50_TEST_DETAILS'').setValue(data.details || '''');',
'      var detail = labTestDetailsContainer();',
'      if (detail) detail.hidden = !data.details;',
'    },',
'    error: function (jqXHR) {',
'      apex.message.alert(labAjaxErrorText(jqXHR, ''Could not load the selected lab test.''));',
'      clearSelectedLabTest();',
'    }',
'  });',
'}',
'function refreshLabOrderPricing() {',
'  refreshLabOrderWorkspace();',
'  if (String(apex.item(''P50_PATIENT_ID'').getValue() || '''').trim() &&',
'      String(apex.item(''P50_TEST_PICK'').getValue() || '''').trim()) {',
'    loadSelectedLabTest();',
'  }',
'}',
'function addLabOrderLine() {',
'  var patientId = String(apex.item(''P50_PATIENT_ID'').getValue() || '''').trim();',
'  var testId = String(apex.item(''P50_TEST_PICK'').getValue() || '''').trim();',
'  var quantity = String(apex.item(''P50_QUANTITY'').getValue() || ''1'').trim();',
'  if (!patientId) {',
'    apex.message.alert(''Select a patient before adding a lab test.'');',
'    apex.item(''P50_PATIENT_ID'').setFocus();',
'    return;',
'  }',
'  if (!/^[0-9]+$/.test(patientId)) {',
'    apex.message.alert(''Please reselect the patient, then try again.'');',
'    return;',
'  }',
'  if (!testId || !/^[0-9]+$/.test(testId)) {',
'    apex.message.alert(''Search for and select an active lab test first.'');',
'    apex.item(''P50_TEST_PICK'').setFocus();',
'    return;',
'  }',
'  if (!/^[1-9][0-9]{0,2}$/.test(quantity)) {',
'    apex.message.alert(''Quantity must be a whole number from 1 to 999.'');',
'    apex.item(''P50_QUANTITY'').setFocus();',
'    return;',
'  }',
'  apex.server.process(''ADD_LAB_ORDER_LINE'', {',
'    x01: patientId, x02: testId, x03: quantity',
'  }, {',
'    dataType: ''json'',',
'    success: function (data) {',
'      if (!data || data.ok !== ''Y'') {',
'        apex.message.alert((data && data.message) || ''The lab test could not be added to this request.'');',
'        return;',
'      }',
'      clearSelectedLabTest();',
'      apex.item(''P50_QUANTITY'').setValue(''1'');',
'      refreshLabOrderWorkspace();',
'      apex.message.showPageSuccess(data.added === ''Y''',
'        ? ''Test added to request.''',
'        : ''The existing test quantity was increased.'');',
'      apex.item(''P50_TEST_PICK'').setFocus();',
'    },',
'    error: function (jqXHR, textStatus, errorThrown) {',
'      console.error(''ADD_LAB_ORDER_LINE failed:'', textStatus, errorThrown, jqXHR && jqXHR.responseText);',
'      apex.message.alert(labAjaxErrorText(jqXHR, ''Could not add the test. Reselect the patient and test, then try again.''));',
'    }',
'  });',
'}',
'function removeLabOrderLine(seqId) {',
'  apex.message.confirm(''Remove this test from the current lab request?'', function (ok) {',
'    if (!ok) return;',
'    apex.server.process(''REMOVE_LAB_ORDER_LINE'', { x01: seqId, pageItems: ''#P50_PATIENT_ID'' }, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''The selected test could not be removed.'');',
'          return;',
'        }',
'        refreshLabOrderWorkspace();',
'        apex.message.showPageSuccess(''Test removed from request.'');',
'      },',
'      error: function (jqXHR) { apex.message.alert(labAjaxErrorText(jqXHR, ''The selected test could not be removed.'')); }',
'    });',
'  });',
'}',
'function adjustLabOrderQty(seqId, delta) {',
'  apex.server.process(''UPDATE_LAB_ORDER_QTY'', { x01: seqId, x02: delta, pageItems: ''#P50_PATIENT_ID'' }, {',
'    dataType: ''json'',',
'    success: function (data) {',
'      if (!data || data.ok !== ''Y'') {',
'        apex.message.alert((data && data.message) || ''Could not update the test quantity.'');',
'        return;',
'      }',
'      refreshLabOrderWorkspace();',
'    },',
'    error: function (jqXHR) { apex.message.alert(labAjaxErrorText(jqXHR, ''Could not update the test quantity.'')); }',
'  });',
'}',
'function confirmClearLabOrder() {',
'  apex.message.confirm(''Clear every test from this request?'', function (ok) {',
'    if (!ok) return;',
'    apex.server.process(''CLEAR_LAB_ORDER'', {}, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''The lab request could not be cleared.'');',
'          return;',
'        }',
'        refreshLabOrderWorkspace();',
'      },',
'      error: function (jqXHR) { apex.message.alert(labAjaxErrorText(jqXHR, ''The lab request could not be cleared.'')); }',
'    });',
'  });',
'}',
'function cancelLabOrder() {',
'  apex.message.confirm(''Cancel this unsaved request and start a new one?'', function (ok) {',
'    if (!ok) return;',
'    apex.server.process(''START_NEW_LAB_ORDER'', {}, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''Could not start a new lab request.'');',
'          return;',
'        }',
'        [''P50_PATIENT_ID'',''P50_IPD_STATUS'',''P50_ADMISSION_ID'',''P50_OPD_VISIT_ID'',',
'         ''P50_SOURCE'',''P50_PRIORITY'',''P50_DOCTOR_ID'',''P50_NOTES'',''P50_TEST_PICK'',',
'         ''P50_TEST_DETAILS'',''P50_QUANTITY'',''P50_DISCOUNT_AMOUNT'',''P50_DISCOUNT_REASON'',',
'         ''P50_PAID_AMOUNT'',''P50_SAVE_AND_PRINT'',''P50_ORDER_ID'',''P50_ORDER_NO'',''P50_BILL_ID''].forEach(function (name) {',
'          if (apex.item(name)) apex.item(name).setValue('''');',
'        });',
'        apex.item(''P50_SOURCE'').setValue(''OPD'');',
'        apex.item(''P50_PRIORITY'').setValue(''ROUTINE'');',
'        apex.item(''P50_QUANTITY'').setValue(''1'');',
'        apex.item(''P50_COLLECTION_AT'').setValue(data.current_time || '''');',
'        apex.item(''P50_DISCOUNT_AMOUNT'').setValue(''0'');',
'        apex.item(''P50_PAID_AMOUNT'').setValue(''0'');',
'        apex.item(''P50_PAYMENT_MODE'').setValue(''CASH'');',
'        apex.item(''P50_SAVE_AND_PRINT'').setValue(''N'');',
'        apex.item(''P50_PRINT_ORDER_ID'').setValue('''');',
'        clearSelectedLabTest();',
'        refreshLabOrderWorkspace();',
'        apex.item(''P50_PATIENT_ID'').setFocus();',
'      },',
'      error: function (jqXHR) { apex.message.alert(labAjaxErrorText(jqXHR, ''Could not start a new lab request.'')); }',
'    });',
'  });',
'}',
'function saveLabOrder(printAfterSave) {',
'  apex.item(''P50_SAVE_AND_PRINT'').setValue(printAfterSave ? ''Y'' : ''N'');',
'  apex.submit({ request: ''PLACE_ORDER'', showWait: true });',
'}',
'function deleteFocusedLabOrderLine() {',
'  var row = document.activeElement && document.activeElement.closest',
'    ? document.activeElement.closest(''#order_lines tbody tr'') : null;',
'  if (!row) {',
'    var rows = document.querySelectorAll(''#order_lines tbody tr'');',
'    if (rows.length) row = rows[rows.length - 1];',
'  }',
'  var link = row && row.querySelector(''a[href*="removeLabOrderLine"]'');',
'  if (link) link.click();',
'}',
'function initLabOrderEntry() {',
'  document.body.classList.add(''hms-lab-page'');',
'  initializeLabOrderLayout();',
'  labSetTestEntryAvailable();',
'  var printId = String(apex.item(''P50_PRINT_ORDER_ID'').getValue() || '''').trim();',
'  if (printId) {',
'    window.setTimeout(function () { window.print(); }, 350);',
'    var clearPrintState = function () {',
'      apex.server.process(''CLEAR_PRINT_MODE'', {}, { dataType: ''json'' });',
'      window.removeEventListener(''afterprint'', clearPrintState);',
'    };',
'    window.addEventListener(''afterprint'', clearPrintState);',
'    window.setTimeout(clearPrintState, 8000);',
'  } else {',
'    window.setTimeout(function () {',
'      refreshLabOrderWorkspace();',
'      apex.item(''P50_PATIENT_ID'').setFocus();',
'    }, 100);',
'  }',
'  apex.jQuery(document)',
'    .off(''.hmsLabEntry'')',
'    .on(''change.hmsLabEntry'', ''#P50_DISCOUNT_AMOUNT,#P50_PAID_AMOUNT,[name="P50_PAYMENT_MODE"]'', function (event) {',
'      if (event.target.name === ''P50_PAYMENT_MODE'' && apex.item(''P50_PAYMENT_MODE'').getValue() === ''CREDIT'') {',
'        apex.item(''P50_PAID_AMOUNT'').setValue(''0'');',
'      }',
'      refreshLabOrderWorkspace();',
'    })',
'    .on(''input.hmsLabEntry'', ''#P50_DISCOUNT_AMOUNT,#P50_PAID_AMOUNT'', function () {',
'      window.clearTimeout(window.hmsLabTotalsTimer);',
'      window.hmsLabTotalsTimer = window.setTimeout(refreshLabOrderWorkspace, 220);',
'    })',
'    .on(''keydown.hmsLabEntry'', function (event) {',
'      if (event.key === ''F2'') {',
'        event.preventDefault();',
'        cancelLabOrder();',
'      } else if (event.key === ''F9'') {',
'        event.preventDefault();',
'        saveLabOrder(false);',
'      } else if (event.key === ''Escape'') {',
'        if (apex.jQuery(event.target).closest(''.ui-dialog'').length) return;',
'        event.preventDefault();',
'        cancelLabOrder();',
'      } else if (event.ctrlKey && event.key.toLowerCase() === ''d'') {',
'        event.preventDefault();',
'        deleteFocusedLabOrderLine();',
'      } else if (event.key === ''Enter'' && event.target.id === ''P50_QUANTITY'') {',
'        event.preventDefault();',
'        if (apex.item(''P50_TEST_PICK'').getValue()) addLabOrderLine();',
'        else apex.item(''P50_TEST_PICK'').setFocus();',
'      }',
'    });',
'}',
'apex.jQuery(initLabOrderEntry);'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body.hms-lab-page, body.hms-lab-page .t-Body, body.hms-lab-page .t-Body-main, body.hms-lab-page .t-Body-content { background:#fff!important; color:#202124!important; font-size:14px!important; }',
'body.hms-lab-page .t-Body-contentInner { padding:12px!important; }',
'body.hms-lab-page .t-Body-title { min-height:46px!important; padding:8px 14px!important; background:#1a73e8!important; box-shadow:none!important; }',
'body.hms-lab-page .t-Body-title h1, body.hms-lab-page .t-Body-title .t-BreadcrumbRegion-title { color:#fff!important; font-size:20px!important; line-height:28px!important; margin:0!important; }',
'body.hms-lab-page .t-Region { border:1px solid #d4dde8!important; margin:0 0 10px!important; background:#fff!important; }',
'body.hms-lab-page .t-Region-header { min-height:34px!important; padding:7px 12px!important; background:#f3f6fa!important; border-bottom:1px solid #dfe5ed!important; }',
'body.hms-lab-page .t-Region-title { color:#263238!important; font-size:15px!important; line-height:20px!important; font-weight:700!important; }',
'body.hms-lab-page .t-Region-body { padding:12px!important; }',
'body.hms-lab-page .t-Form-fieldContainer { margin:0!important; padding:0!important; min-width:0!important; }',
'body.hms-lab-page .t-Form-fieldContainer--floatingLabel .t-Form-labelContainer { position:static!important; display:block!important; width:auto!important; height:auto!important; margin:0!important; padding:0!important; transform:none!important; }',
'body.hms-lab-page .t-Form-fieldContainer--floatingLabel .t-Form-label { position:static!important; display:block!important; width:auto!important; margin:0 0 5px!important; padding:0!important; transform:none!important; color:#344054!important; font-size:13px!important; line-height:18px!important; font-weight:600!important; }',
'body.hms-lab-page .t-Form-label { color:#344054!important; font-size:13px!important; line-height:18px!important; font-weight:600!important; margin-bottom:5px!important; }',
'body.hms-lab-page .apex-item-text, body.hms-lab-page .apex-item-select, body.hms-lab-page .apex-item-textarea { min-height:40px!important; height:40px!important; padding:8px 10px!important; font-size:14px!important; border:1px solid #b8c4d1!important; border-radius:4px!important; box-shadow:none!important; }',
'body.hms-lab-page .apex-item-text:focus, body.hms-lab-page .apex-item-select:focus, body.hms-lab-page .apex-item-textarea:focus { border-color:#1a73e8!important; outline:1px solid #1a73e8!important; }',
'body.hms-lab-page .apex-item-textarea { min-height:66px!important; height:66px!important; }',
'body.hms-lab-page .t-Button, body.hms-lab-page .a-Button { min-height:40px!important; padding:8px 14px!important; border-radius:4px!important; font-size:14px!important; }',
'body.hms-lab-page .t-Button--hot, body.hms-lab-page .a-Button--hot { background:#1a73e8!important; color:#fff!important; }',
'body.hms-lab-page .t-Button.is-disabled, body.hms-lab-page .t-Button[disabled] { opacity:.5!important; cursor:not-allowed!important; }',
'body.hms-lab-page .t-Button--danger { color:#c62828!important; border-color:#c62828!important; }',
'body.hms-lab-page .t-Report-report { width:100%; table-layout:auto; }',
'body.hms-lab-page .t-Report-report th { background:#edf3fc!important; color:#263238!important; font-size:13px!important; padding:8px 10px!important; white-space:nowrap; }',
'body.hms-lab-page .t-Report-report td { color:#202124!important; font-size:13px!important; padding:7px 10px!important; line-height:19px!important; }',
'body.hms-lab-page #order_lines .t-Region-bodyWrap { max-height:330px!important; overflow:auto!important; }',
'body.hms-lab-page #order_lines .t-Region-body { padding:0!important; }',
'body.hms-lab-page #order_lines .t-Report-report tr { height:34px; }',
'body.hms-lab-page #order_lines .t-Report-report a { color:#1a73e8!important; font-weight:700; text-decoration:none; }',
'body.hms-lab-page .hms-patient-summary-row { display:grid!important; grid-template-columns:minmax(300px,4fr) minmax(0,8fr)!important; gap:10px!important; align-items:stretch!important; margin:0 0 10px!important; }',
'body.hms-lab-page .hms-patient-summary-row > .col { width:auto!important; max-width:none!important; flex:initial!important; float:none!important; padding:0!important; }',
'body.hms-lab-page .hms-order-fields, body.hms-lab-page .hms-test-fields, body.hms-lab-page .hms-summary-fields { display:grid!important; grid-template-columns:repeat(12,minmax(0,1fr))!important; gap:12px 14px!important; align-items:end!important; width:100%!important; }',
'body.hms-lab-page .hms-lab-grid-cell { min-width:0!important; width:auto!important; max-width:none!important; flex:initial!important; float:none!important; padding:0!important; margin:0!important; }',
'body.hms-lab-page .hms-test-fields .hms-field-add { display:flex; align-items:end; }',
'body.hms-lab-page .hms-test-fields #ADD_TEST { width:100%; margin-top:23px; }',
'body.hms-lab-page .hms-test-fields .hms-test-details { grid-column:1/-1!important; min-height:36px; }',
'body.hms-lab-page .hms-test-details[hidden] { display:none!important; }',
'body.hms-lab-page .hms-test-details { padding:8px 10px!important; background:#f7f9fc!important; border:1px dashed #b8c4d1!important; }',
'body.hms-lab-page .hms-field-hint { padding:9px 12px; margin:0 0 10px; border-left:3px solid #1a73e8; background:#eef4ff; color:#344054; font-size:13px; }',
'body.hms-lab-page .hms-field-hint[hidden] { display:none!important; }',
'body.hms-lab-page .hms-kpi-row { display:grid; grid-template-columns:repeat(3,minmax(0,1fr)); gap:8px; margin:0; }',
'body.hms-lab-page .hms-kpi-row .hms-kpi { min-height:56px!important; padding:7px 9px!important; border:1px solid #d9e1ea!important; border-radius:4px!important; box-shadow:none!important; color:#202124!important; }',
'body.hms-lab-page .hms-kpi.blue { background:#eaf2ff!important; border-left:3px solid #1a73e8!important; }',
'body.hms-lab-page .hms-kpi.green { background:#edf7ed!important; border-left:3px solid #188038!important; }',
'body.hms-lab-page .hms-kpi.red { background:#fcebea!important; border-left:3px solid #d93025!important; }',
'body.hms-lab-page .hms-kpi.teal, body.hms-lab-page .hms-kpi.orange { background:#f5f8fc!important; border-left:3px solid #5f6368!important; }',
'body.hms-lab-page .hms-kpi-lbl { display:block; color:#5f6368!important; font-size:10px!important; line-height:14px!important; text-transform:uppercase; }',
'body.hms-lab-page .hms-kpi-val { display:block; color:#202124!important; font-size:16px!important; line-height:21px!important; font-weight:700!important; white-space:nowrap; }',
'body.hms-lab-page #order_summary .hms-summary-fields { margin-top:10px; }',
'body.hms-lab-page #order_summary .t-Region-body { padding:12px!important; }',
'body.hms-lab-page #patient_snapshot .t-Report-report td, body.hms-lab-page #patient_snapshot .t-Report-report th { white-space:nowrap; }',
'body.hms-lab-page #patient_snapshot .t-Region-body { min-height:72px; }',
'body.hms-lab-page .hms-lab-screen .t-Region-bodyWrap { overflow:visible; }',
'body.hms-lab-page .hms-lab-print { display:none!important; }',
'body.hms-lab-page .t-Alert--success { border-left:3px solid #188038!important; color:#137333!important; }',
'body.hms-lab-page .t-Alert--danger, body.hms-lab-page .t-Alert--warning { border-left:3px solid #d93025!important; color:#b3261e!important; }',
'@media (max-width:1000px) {',
'  body.hms-lab-page .hms-patient-summary-row { grid-template-columns:1fr!important; }',
'  body.hms-lab-page .hms-order-fields, body.hms-lab-page .hms-test-fields, body.hms-lab-page .hms-summary-fields { grid-template-columns:repeat(6,minmax(0,1fr))!important; }',
'  body.hms-lab-page .hms-order-fields .hms-field-source, body.hms-lab-page .hms-order-fields .hms-field-priority, body.hms-lab-page .hms-order-fields .hms-field-doctor, body.hms-lab-page .hms-order-fields .hms-field-collection, body.hms-lab-page .hms-test-fields .hms-field-test, body.hms-lab-page .hms-test-fields .hms-field-quantity, body.hms-lab-page .hms-test-fields .hms-field-add { grid-column:span 6!important; }',
'  body.hms-lab-page .hms-test-fields .hms-test-details, body.hms-lab-page .hms-order-fields .hms-field-notes, body.hms-lab-page .hms-summary-fields .hms-field-discount-reason, body.hms-lab-page .hms-summary-fields .hms-field-payment { grid-column:1/-1!important; }',
'}',
'@media (max-width:640px) {',
'  body.hms-lab-page .t-Body-contentInner { padding:6px!important; }',
'  body.hms-lab-page .hms-order-fields, body.hms-lab-page .hms-test-fields, body.hms-lab-page .hms-summary-fields { grid-template-columns:1fr!important; }',
'  body.hms-lab-page .hms-order-fields .hms-lab-grid-cell, body.hms-lab-page .hms-test-fields .hms-lab-grid-cell, body.hms-lab-page .hms-summary-fields .hms-lab-grid-cell { grid-column:1/-1!important; }',
'  body.hms-lab-page .hms-kpi-row { grid-template-columns:repeat(2,minmax(0,1fr)); }',
'}',
'@media print {',
'  body.hms-lab-page, body.hms-lab-page .t-Body, body.hms-lab-page .t-Body-main, body.hms-lab-page .t-Body-content, body.hms-lab-page .t-Body-contentInner { background:#fff!important; padding:0!important; margin:0!important; }',
'  body.hms-lab-page .t-Header, body.hms-lab-page .t-Body-nav, body.hms-lab-page .t-Body-title, body.hms-lab-page .t-Footer, body.hms-lab-page .hms-lab-screen, body.hms-lab-page .t-Body-side { display:none!important; }',
'  body.hms-lab-page .hms-lab-print { display:block!important; border:0!important; margin:0 0 8px!important; }',
'  body.hms-lab-page .hms-lab-print .t-Region-header { display:none!important; }',
'  body.hms-lab-page .hms-lab-print .t-Region-body { padding:0!important; }',
'  body.hms-lab-page .hms-lab-print table { width:100%!important; border-collapse:collapse!important; }',
'  body.hms-lab-page .hms-lab-print th, body.hms-lab-page .hms-lab-print td { border:1px solid #555!important; padding:5px!important; font-size:10pt!important; }',
'  body.hms-lab-page .hms-lab-print h1 { color:#000!important; font-size:18pt!important; }',
'  @page { size:auto; margin:12mm; }',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(38835345699176383)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000101)
,p_plug_name=>'Patient & Encounter'
,p_region_name=>'patient_order'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>4
,p_region_css_classes=>'hms-lab-screen'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(50000000000000102)
,p_name=>'Patient Snapshot'
,p_region_name=>'patient_snapshot'
,p_template=>4072358936313175081
,p_display_sequence=>20
,p_region_css_classes=>'hms-lab-screen hms-wide'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>8
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.MRN,',
'       REGEXP_REPLACE(TRIM(p.FIRST_NAME || '' '' || p.MIDDLE_NAME || '' '' || p.LAST_NAME), '' +'', '' '') AS PATIENT_NAME,',
'       p.GENDER,',
'       CASE',
'           WHEN p.DATE_OF_BIRTH IS NOT NULL THEN FN_CALCULATE_AGE(p.DATE_OF_BIRTH)',
'           WHEN p.AGE_YEARS IS NOT NULL THEN TO_CHAR(p.AGE_YEARS) || ''Y''',
'                || CASE WHEN p.AGE_MONTHS IS NOT NULL THEN '' '' || TO_CHAR(p.AGE_MONTHS) || ''M'' END',
'                || CASE WHEN p.AGE_DAYS IS NOT NULL THEN '' '' || TO_CHAR(p.AGE_DAYS) || ''D'' END',
'           WHEN p.AGE_MONTHS IS NOT NULL THEN TO_CHAR(p.AGE_MONTHS) || ''M''',
'                || CASE WHEN p.AGE_DAYS IS NOT NULL THEN '' '' || TO_CHAR(p.AGE_DAYS) || ''D'' END',
'           WHEN p.AGE_DAYS IS NOT NULL THEN TO_CHAR(p.AGE_DAYS) || ''D''',
'           ELSE ''Not recorded''',
'       END AS AGE,',
'       NVL(p.BLOOD_GROUP, ''Not recorded'') AS BLOOD_GROUP,',
'       p.PHONE_PRIMARY,',
'       p.PATIENT_CATEGORY',
'  FROM HMS_PATIENT p',
' WHERE p.PATIENT_ID = :P50_PATIENT_ID',
'   AND p.BRANCH_ID = :G_BRANCH_ID',
'   AND p.IS_ACTIVE = ''Y'''))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PATIENT_ID'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>1
,p_query_no_data_found=>'Choose a patient to view demographics.'
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000701)
,p_query_column_id=>1
,p_column_alias=>'MRN'
,p_column_display_sequence=>10
,p_column_heading=>'MRN'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000702)
,p_query_column_id=>2
,p_column_alias=>'PATIENT_NAME'
,p_column_display_sequence=>20
,p_column_heading=>'Patient Name'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000703)
,p_query_column_id=>3
,p_column_alias=>'GENDER'
,p_column_display_sequence=>30
,p_column_heading=>'Sex'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000704)
,p_query_column_id=>4
,p_column_alias=>'AGE'
,p_column_display_sequence=>40
,p_column_heading=>'Age'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000705)
,p_query_column_id=>5
,p_column_alias=>'BLOOD_GROUP'
,p_column_display_sequence=>50
,p_column_heading=>'Blood Group'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000706)
,p_query_column_id=>6
,p_column_alias=>'PHONE_PRIMARY'
,p_column_display_sequence=>60
,p_column_heading=>'Phone'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000707)
,p_query_column_id=>7
,p_column_alias=>'PATIENT_CATEGORY'
,p_column_display_sequence=>70
,p_column_heading=>'Tariff Category'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000103)
,p_plug_name=>'Order Details'
,p_region_name=>'order_details'

,p_region_css_classes=>'hms-lab-screen'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>12
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000104)
,p_plug_name=>'Test Catalog'
,p_region_name=>'test_catalog'

,p_region_css_classes=>'hms-lab-screen'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>8
,p_plug_source_type=>'NATIVE_STATIC'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="hms-field-hint" id="lab_patient_hint">Select a patient first. Test search and quantity entry become available after selection.</div>'))
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000105)
,p_plug_name=>'Request Totals'
,p_region_name=>'order_summary'

,p_region_css_classes=>'hms-lab-screen'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_grid_column_span=>4
,p_plug_source_type=>'NATIVE_STATIC'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="hms-kpi-row" aria-live="polite">',
'  <div class="hms-kpi teal"><span class="hms-kpi-lbl">Tests</span><span class="hms-kpi-val" data-lab-total="tests">0</span></div>',
'  <div class="hms-kpi blue"><span class="hms-kpi-lbl">Gross (Tk)</span><span class="hms-kpi-val" data-lab-total="gross">0.00</span></div>',
'  <div class="hms-kpi orange"><span class="hms-kpi-lbl">Discount (Tk)</span><span class="hms-kpi-val" data-lab-total="discount">0.00</span></div>',
'  <div class="hms-kpi blue"><span class="hms-kpi-lbl">Net incl. VAT (Tk)</span><span class="hms-kpi-val" data-lab-total="net">0.00</span></div>',
'  <div class="hms-kpi green"><span class="hms-kpi-lbl">Paid now (Tk)</span><span class="hms-kpi-val" data-lab-total="paid">0.00</span></div>',
'  <div class="hms-kpi red"><span class="hms-kpi-lbl">Due estimate (Tk)</span><span class="hms-kpi-val" data-lab-total="due">0.00</span></div>',
'</div>',
'<div class="hms-note hms-note--info"><span>Estimate only; billing page / IPD ledger remains authoritative.</span></div>'))
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(50000000000000106)
,p_name=>'Requested Tests'
,p_region_name=>'order_lines'
,p_template=>4072358936313175081
,p_display_sequence=>60
,p_region_css_classes=>'hms-lab-screen hms-lab-grid hms-wide'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>12
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH selected_tests AS (',
'    SELECT c.SEQ_ID AS REMOVE_ID,',
'           cat.CATEGORY_NAME,',
'           s.SERVICE_CODE,',
'           s.SERVICE_NAME,',
'           CASE WHEN s.SAMPLE_REQUIRED = ''Y''',
'                THEN NVL(s.SAMPLE_TYPE, ''Specimen setup needed'')',
'                ELSE ''No specimen required''',
'           END AS SPECIMEN,',
'           NVL(TO_NUMBER(NULLIF(c.C004, '''')), 1) AS QUANTITY,',
'           FN_GET_SERVICE_RATE(',
'               s.SERVICE_ID,',
'               :G_BRANCH_ID,',
'               NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'               CASE WHEN :P50_SOURCE = ''EMERGENCY'' OR :P50_PRIORITY = ''STAT''',
'                    THEN ''Y'' ELSE ''N'' END) AS UNIT_RATE',
'      FROM APEX_COLLECTIONS c',
'      JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'      JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'      JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
'     WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'       AND c.C003 = TO_CHAR(:G_BRANCH_ID)',
')',
'SELECT REMOVE_ID,',
'       CATEGORY_NAME,',
'       SERVICE_CODE,',
'       SERVICE_NAME,',
'       SPECIMEN,',
'       QUANTITY,',
'       ''-'' AS QTY_MINUS,',
'       ''+'' AS QTY_PLUS,',
'       UNIT_RATE,',
'       ROUND(UNIT_RATE * QUANTITY, 2) AS LINE_TOTAL',
'  FROM selected_tests',
' ORDER BY REMOVE_ID'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PATIENT_ID,P50_SOURCE,P50_PRIORITY'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>100
,p_query_no_data_found=>'Select a patient and add tests to build this request.'
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000711)
,p_query_column_id=>1
,p_column_alias=>'REMOVE_ID'
,p_column_display_sequence=>10
,p_column_link=>'javascript:removeLabOrderLine(#REMOVE_ID#);'
,p_column_linktext=>'Remove'
,p_column_alignment=>'CENTER'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000714)
,p_query_column_id=>2
,p_column_alias=>'CATEGORY_NAME'
,p_column_display_sequence=>20
,p_column_heading=>'Department'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000715)
,p_query_column_id=>3
,p_column_alias=>'SERVICE_CODE'
,p_column_display_sequence=>30
,p_column_heading=>'Code'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000716)
,p_query_column_id=>4
,p_column_alias=>'SERVICE_NAME'
,p_column_display_sequence=>40
,p_column_heading=>'Test'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000717)
,p_query_column_id=>5
,p_column_alias=>'SPECIMEN'
,p_column_display_sequence=>50
,p_column_heading=>'Sample'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000718)
,p_query_column_id=>6
,p_column_alias=>'QUANTITY'
,p_column_display_sequence=>60
,p_column_heading=>'Qty'
,p_column_alignment=>'CENTER'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000719)
,p_query_column_id=>7
,p_column_alias=>'QTY_MINUS'
,p_column_display_sequence=>70
,p_column_link=>'javascript:adjustLabOrderQty(#REMOVE_ID#,-1);'
,p_column_linktext=>'−'
,p_column_alignment=>'CENTER'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000720)
,p_query_column_id=>8
,p_column_alias=>'QTY_PLUS'
,p_column_display_sequence=>80
,p_column_link=>'javascript:adjustLabOrderQty(#REMOVE_ID#,1);'
,p_column_linktext=>'+'
,p_column_alignment=>'CENTER'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000721)
,p_query_column_id=>9
,p_column_alias=>'UNIT_RATE'
,p_column_display_sequence=>90
,p_column_heading=>'Rate (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000722)
,p_query_column_id=>10
,p_column_alias=>'LINE_TOTAL'
,p_column_display_sequence=>100
,p_column_heading=>'Amount (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);

wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000108)
,p_plug_name=>'Lab Request Print Title'
,p_region_name=>'lab_print_title'
,p_region_css_classes=>'hms-lab-print'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>80
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>12
,p_plug_source_type=>'NATIVE_STATIC'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h1>Laboratory Test Request</h1>',
'<p>Request copy · Print after saving</p>'))
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(50000000000000109)
,p_name=>'Saved Order Patient Details'
,p_region_name=>'lab_print_patient'
,p_region_css_classes=>'hms-lab-print hms-wide'
,p_template=>4072358936313175081
,p_display_sequence=>90
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>12
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT o.ORDER_NO,',
'       p.MRN,',
'       REGEXP_REPLACE(TRIM(p.FIRST_NAME || '' '' || p.MIDDLE_NAME || '' '' || p.LAST_NAME), '' +'', '' '') AS PATIENT_NAME,',
'       p.GENDER,',
'       CASE WHEN p.DATE_OF_BIRTH IS NOT NULL THEN FN_CALCULATE_AGE(p.DATE_OF_BIRTH)',
'            WHEN p.AGE_YEARS IS NOT NULL THEN TO_CHAR(p.AGE_YEARS) || ''Y''',
'            ELSE ''Not recorded'' END AS AGE,',
'       p.PHONE_PRIMARY,',
'       o.ORDER_SOURCE,',
'       o.ORDER_DATE,',
'       o.REQUESTED_COLLECTION_AT,',
'       NVL(''Dr. '' || TRIM(e.FIRST_NAME || '' '' || e.LAST_NAME), ''Not specified'') AS REFERRED_DOCTOR',
'  FROM HMS_INVESTIGATION_ORDER o',
'  JOIN HMS_PATIENT p ON p.PATIENT_ID = o.PATIENT_ID',
'  LEFT JOIN HMS_DOCTOR d ON d.DOCTOR_ID = o.REFERRED_DOCTOR_ID',
'  LEFT JOIN HMS_EMPLOYEE e ON e.EMPLOYEE_ID = d.EMPLOYEE_ID',
' WHERE o.ORDER_ID = TO_NUMBER(:P50_PRINT_ORDER_ID)',
'   AND o.BRANCH_ID = :G_BRANCH_ID',
'   AND o.IS_ACTIVE = ''Y'''))
,p_ajax_enabled=>'N'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>1
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000751)
,p_query_column_id=>1
,p_column_alias=>'ORDER_NO'
,p_column_display_sequence=>10
,p_column_heading=>'Order No.'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000752)
,p_query_column_id=>2
,p_column_alias=>'MRN'
,p_column_display_sequence=>20
,p_column_heading=>'MRN'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000753)
,p_query_column_id=>3
,p_column_alias=>'PATIENT_NAME'
,p_column_display_sequence=>30
,p_column_heading=>'Patient'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000754)
,p_query_column_id=>4
,p_column_alias=>'GENDER'
,p_column_display_sequence=>40
,p_column_heading=>'Sex'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000755)
,p_query_column_id=>5
,p_column_alias=>'AGE'
,p_column_display_sequence=>50
,p_column_heading=>'Age'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000756)
,p_query_column_id=>6
,p_column_alias=>'PHONE_PRIMARY'
,p_column_display_sequence=>60
,p_column_heading=>'Mobile'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000757)
,p_query_column_id=>7
,p_column_alias=>'ORDER_SOURCE'
,p_column_display_sequence=>70
,p_column_heading=>'Source'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000758)
,p_query_column_id=>8
,p_column_alias=>'ORDER_DATE'
,p_column_display_sequence=>80
,p_column_heading=>'Ordered'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000759)
,p_query_column_id=>9
,p_column_alias=>'REQUESTED_COLLECTION_AT'
,p_column_display_sequence=>90
,p_column_heading=>'Requested collection'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000760)
,p_query_column_id=>10
,p_column_alias=>'REFERRED_DOCTOR'
,p_column_display_sequence=>100
,p_column_heading=>'Referring doctor'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(50000000000000110)
,p_name=>'Saved Order Tests'
,p_region_name=>'lab_print_lines'
,p_region_css_classes=>'hms-lab-print hms-wide'
,p_template=>4072358936313175081
,p_display_sequence=>100
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>12
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.SERVICE_CODE, d.SERVICE_NAME, d.QUANTITY,',
'       d.CHARGE_AMOUNT, d.DISCOUNT_AMOUNT, d.NET_AMOUNT',
'  FROM HMS_INVESTIGATION_ORDER_DTL d',
'  JOIN HMS_INVESTIGATION_ORDER o ON o.ORDER_ID = d.ORDER_ID',
'  JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = d.SERVICE_ID',
' WHERE d.ORDER_ID = TO_NUMBER(:P50_PRINT_ORDER_ID)',
'   AND o.BRANCH_ID = :G_BRANCH_ID',
'   AND d.IS_ACTIVE = ''Y''',
' ORDER BY d.ORDER_DTL_ID'))
,p_ajax_enabled=>'N'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>100
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000761)
,p_query_column_id=>1
,p_column_alias=>'SERVICE_CODE'
,p_column_display_sequence=>10
,p_column_heading=>'Code'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000762)
,p_query_column_id=>2
,p_column_alias=>'SERVICE_NAME'
,p_column_display_sequence=>20
,p_column_heading=>'Test'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000763)
,p_query_column_id=>3
,p_column_alias=>'QUANTITY'
,p_column_display_sequence=>30
,p_column_heading=>'Qty'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000764)
,p_query_column_id=>4
,p_column_alias=>'CHARGE_AMOUNT'
,p_column_display_sequence=>40
,p_column_heading=>'Gross (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000765)
,p_query_column_id=>5
,p_column_alias=>'DISCOUNT_AMOUNT'
,p_column_display_sequence=>50
,p_column_heading=>'Discount (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000766)
,p_query_column_id=>6
,p_column_alias=>'NET_AMOUNT'
,p_column_display_sequence=>60
,p_column_heading=>'Net (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);

wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000107)
,p_plug_name=>'Order Actions'
,p_region_name=>'order_actions'
,p_region_template_options=>'#DEFAULT#'
,p_region_css_classes=>'hms-lab-screen'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>70
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>12
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10733559493686092)
,p_plug_name=>'Breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_menu_id=>wwv_flow_imp.id(38616119280918583)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(50000000000000301)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(50000000000000104)
,p_button_name=>'ADD_TEST'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Add test to request'
,p_button_position=>'BODY'
,p_button_is_hot=>'Y'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(50000000000000302)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(50000000000000107)
,p_button_name=>'CLEAR_REQUEST'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel / New (Esc)'
,p_button_position=>'BODY'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(50000000000000303)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(50000000000000107)
,p_button_name=>'PLACE_ORDER'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit lab order (F9)'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-flask'
);

wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(50000000000000304)
,p_button_sequence=>15
,p_button_plug_id=>wwv_flow_imp.id(50000000000000107)
,p_button_name=>'SAVE_PRINT'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Save & Print'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-print'
);

wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000201)
,p_name=>'P50_PATIENT_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(50000000000000101)
,p_prompt=>'Patient (MRN, name or phone)'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT D, R',
'  FROM VW_LOV_PATIENT',
' WHERE BRANCH_ID = :G_BRANCH_ID',
' ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Search active patients -'
,p_cSize=>45
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'STARTS_WITH',
  'min_chars', '3')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000208)
,p_name=>'P50_IPD_STATUS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(50000000000000101)
,p_prompt=>'Encounter context'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_item_default=>'Select a patient'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000202)
,p_name=>'P50_ADMISSION_ID'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(50000000000000101)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000203)
,p_name=>'P50_OPD_VISIT_ID'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(50000000000000101)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000204)
,p_name=>'P50_SOURCE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_prompt=>'Order source'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_item_default=>'OPD'

,p_lov=>'STATIC:OPD;OPD,IPD;IPD,Emergency;EMERGENCY,External;EXTERNAL'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000205)
,p_name=>'P50_PRIORITY'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_prompt=>'Priority'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_item_default=>'ROUTINE'

,p_lov=>'STATIC:Routine;ROUTINE,Urgent;URGENT,STAT;STAT'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000206)
,p_name=>'P50_DOCTOR_ID'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_prompt=>'Referring clinician'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT D, R',
'  FROM VW_LOV_DOCTOR',
' WHERE BRANCH_ID = :G_BRANCH_ID',
' ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Optional -'
,p_cSize=>35
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '3')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000207)
,p_name=>'P50_NOTES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_prompt=>'Clinical indication / notes'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>2000
,p_cHeight=>3
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000209)
,p_name=>'P50_TEST_PICK'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(50000000000000104)
,p_prompt=>'Search test by name or code'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.CATEGORY_NAME || '' - '' || s.SERVICE_CODE || '' - '' || s.SERVICE_NAME AS D,',
'       s.SERVICE_ID AS R',
'  FROM HMS_SERVICE_MASTER s',
'  JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID',
' WHERE s.IS_ACTIVE = ''Y''',
'   AND c.IS_ACTIVE = ''Y''',
'   AND s.REPORTING_SECTION IS NOT NULL',
'   AND c.CATEGORY_TYPE = ''LAB''',
' ORDER BY c.DISPLAY_ORDER, s.SERVICE_NAME'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Search active lab test -'
,p_cSize=>55
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'DIALOG',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '3')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000210)
,p_name=>'P50_ORDER_ID'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000211)
,p_name=>'P50_ORDER_NO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000212)
,p_name=>'P50_BILL_ID'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);

wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000213)
,p_name=>'P50_COLLECTION_AT'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_prompt=>'Collection date / time'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_item_default_type=>'PLSQL_EXPRESSION'
,p_item_default=>'TO_CHAR(SYSDATE, ''YYYY-MM-DD HH24:MI'')'
,p_cSize=>20
,p_cMaxlength=>16
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000214)
,p_name=>'P50_QUANTITY'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(50000000000000104)
,p_prompt=>'Qty'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_item_default=>'1'
,p_cSize=>5
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maxValue', '999',
  'minValue', '1',
  'numberAlignment', 'right',
  'step', '1')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000215)
,p_name=>'P50_TEST_DETAILS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(50000000000000104)
,p_prompt=>'Selected test / section / sample / rate'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000216)
,p_name=>'P50_DISCOUNT_AMOUNT'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(50000000000000105)
,p_prompt=>'Discount (Tk)'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_item_default=>'0'
,p_cSize=>10
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'minValue', '0',
  'numberAlignment', 'right',
  'step', '0.01')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000217)
,p_name=>'P50_DISCOUNT_REASON'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(50000000000000105)
,p_prompt=>'Discount reason (required if discount > 0)'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>24
,p_cMaxlength=>500
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000218)
,p_name=>'P50_PAID_AMOUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(50000000000000105)
,p_prompt=>'Paid now (Tk)'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_item_default=>'0'
,p_cSize=>10
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'minValue', '0',
  'numberAlignment', 'right',
  'step', '0.01')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000219)
,p_name=>'P50_PAYMENT_MODE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(50000000000000105)
,p_prompt=>'Payment mode'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_item_default=>'CASH'
,p_lov=>'STATIC:Cash;CASH,Card;CARD,bKash;BKASH,Credit;CREDIT'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000220)
,p_name=>'P50_SAVE_AND_PRINT'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(50000000000000221)
,p_name=>'P50_PRINT_ORDER_ID'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(50000000000000103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);

wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(50000000000000501)
,p_validation_name=>'Order source and encounter match'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  RETURN (',
'       (:P50_SOURCE = ''IPD'' AND :P50_ADMISSION_ID IS NOT NULL)',
'    OR (:P50_SOURCE <> ''IPD'' AND :P50_ADMISSION_ID IS NULL)',
'  );',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'An active admission requires source IPD; non-IPD orders cannot use an admission.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(50000000000000502)
,p_validation_name=>'Verify active admission'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count PLS_INTEGER;',
'BEGIN',
'    SELECT COUNT(*)',
'      INTO l_count',
'      FROM HMS_IPD_ADMISSION a',
'     WHERE a.ADMISSION_ID = TO_NUMBER(:P50_ADMISSION_ID)',
'       AND a.PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'       AND a.BRANCH_ID = TO_NUMBER(:G_BRANCH_ID)',
'       AND a.ADMISSION_STATUS IN (''ADMITTED'', ''DISCHARGE_INITIATED'')',
'       AND a.IS_ACTIVE = ''Y'';',
'    RETURN l_count = 1;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'The selected admission is no longer active for this patient in this branch.'
,p_validation_condition=>'P50_ADMISSION_ID'
,p_validation_condition_type=>'ITEM_IS_NOT_NULL'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000401)
,p_name=>'PATIENT_OR_ENCOUNTER_CHANGED'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM',p_triggering_element=>'P50_PATIENT_ID'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000402)
,p_event_id=>wwv_flow_imp.id(50000000000000401)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_patient_count PLS_INTEGER;',
'    l_ipd_count     PLS_INTEGER;',
'    l_admission_id  HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;',
'    l_admission_no  HMS_IPD_ADMISSION.ADMISSION_NO%TYPE;',
'    l_admission_branch HMS_IPD_ADMISSION.BRANCH_ID%TYPE;',
'    l_opd_visit_id  HMS_OPD_VISIT.VISIT_ID%TYPE;',
'    l_opd_visit_no  HMS_OPD_VISIT.VISIT_NO%TYPE;',
'BEGIN',
'    :P50_ADMISSION_ID := NULL;',
'    :P50_OPD_VISIT_ID := NULL;',
'    :P50_SOURCE := ''OPD'';',
'    :P50_IPD_STATUS := ''Select a patient'';',
'',
'    IF :P50_PATIENT_ID IS NOT NULL THEN',
'        SELECT COUNT(*)',
'          INTO l_patient_count',
'          FROM HMS_PATIENT',
'         WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND BRANCH_ID = :G_BRANCH_ID',
'           AND IS_ACTIVE = ''Y'';',
'        IF l_patient_count <> 1 THEN',
'            RAISE_APPLICATION_ERROR(-20061, ''Select an active patient from this branch.'');',
'        END IF;',
'',
'        SELECT COUNT(*), MAX(ADMISSION_ID), MAX(BRANCH_ID), MAX(ADMISSION_NO)',
'          INTO l_ipd_count, l_admission_id, l_admission_branch, l_admission_no',
'          FROM HMS_IPD_ADMISSION',
'         WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND IS_ACTIVE = ''Y''',
'           AND ADMISSION_STATUS IN (''ADMITTED'', ''DISCHARGE_INITIATED'');',
'',
'        IF l_ipd_count > 1 THEN',
'            RAISE_APPLICATION_ERROR(-20057, ''Multiple current admissions found. Ask IPD staff to resolve the duplicate records.'');',
'        ELSIF l_ipd_count = 1 THEN',
'            IF l_admission_branch <> :G_BRANCH_ID THEN',
'                RAISE_APPLICATION_ERROR(-20058, ''This patient is admitted at another branch. Switch to that branch first.'');',
'            END IF;',
'            :P50_ADMISSION_ID := TO_CHAR(l_admission_id);',
'            :P50_SOURCE := ''IPD'';',
'            :P50_IPD_STATUS := ''IPD - admission '' || l_admission_no;',
'        ELSE',
'            SELECT MAX(VISIT_ID) KEEP (DENSE_RANK LAST ORDER BY VISIT_DATE, NVL(VISIT_TIME, TIMESTAMP ''1900-01-01 00:00:00''), VISIT_ID),',
'                   MAX(VISIT_NO) KEEP (DENSE_RANK LAST ORDER BY VISIT_DATE, NVL(VISIT_TIME, TIMESTAMP ''1900-01-01 00:00:00''), VISIT_ID)',
'              INTO l_opd_visit_id, l_opd_visit_no',
'              FROM HMS_OPD_VISIT',
'             WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'               AND BRANCH_ID = :G_BRANCH_ID',
'               AND VISIT_DATE = TRUNC(SYSDATE)',
'               AND IS_ACTIVE = ''Y''',
'               AND VISIT_STATUS IN (''WAITING'', ''IN_CONSULTATION'', ''COMPLETED'');',
'',
'            IF l_opd_visit_id IS NOT NULL THEN',
'                :P50_OPD_VISIT_ID := TO_CHAR(l_opd_visit_id);',
'                :P50_IPD_STATUS := ''OPD - visit '' || l_opd_visit_no;',
'            ELSE',
'                :P50_IPD_STATUS := ''OPD - walk-in'';',
'            END IF;',
'        END IF;',
'    END IF;',
'END;'))
,p_attribute_02=>'P50_PATIENT_ID'
,p_attribute_03=>'P50_ADMISSION_ID,P50_OPD_VISIT_ID,P50_SOURCE,P50_IPD_STATUS'
,p_attribute_04=>'Y'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000403)
,p_event_id=>wwv_flow_imp.id(50000000000000401)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(50000000000000102)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000412)
,p_event_id=>wwv_flow_imp.id(50000000000000401)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'clearSelectedLabTest(); refreshLabOrderWorkspace();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000404)
,p_name=>'ADD_TEST_TO_REQUEST'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON',p_triggering_button_id=>wwv_flow_imp.id(50000000000000301)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000405)
,p_event_id=>wwv_flow_imp.id(50000000000000404)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'addLabOrderLine();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000406)
,p_name=>'CLEAR_CURRENT_REQUEST'
,p_event_sequence=>30
,p_triggering_element_type=>'BUTTON',p_triggering_button_id=>wwv_flow_imp.id(50000000000000302)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000407)
,p_event_id=>wwv_flow_imp.id(50000000000000406)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'cancelLabOrder();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000408)
,p_name=>'REFRESH_FOR_SOURCE'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM',p_triggering_element=>'P50_SOURCE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000409)
,p_event_id=>wwv_flow_imp.id(50000000000000408)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'refreshLabOrderPricing();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000410)
,p_name=>'REFRESH_FOR_PRIORITY'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM',p_triggering_element=>'P50_PRIORITY'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000411)
,p_event_id=>wwv_flow_imp.id(50000000000000410)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'refreshLabOrderPricing();'
);

wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000414)
,p_name=>'SELECTED_LAB_TEST_CHANGED'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM',p_triggering_element=>'P50_TEST_PICK'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000415)
,p_event_id=>wwv_flow_imp.id(50000000000000414)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'loadSelectedLabTest();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000418)
,p_name=>'SAVE_AND_PRINT_LAB_ORDER'
,p_event_sequence=>80
,p_triggering_element_type=>'BUTTON',p_triggering_button_id=>wwv_flow_imp.id(50000000000000304)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000419)
,p_event_id=>wwv_flow_imp.id(50000000000000418)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'saveLabOrder(true);'
);

wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000601)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CREATE_LAB_ORDER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_order_no          VARCHAR2(30);',
'    l_patient_count     PLS_INTEGER;',
'    l_ipd_count         PLS_INTEGER;',
'    l_ipd_admission_id  HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;',
'    l_ipd_branch_id     HMS_IPD_ADMISSION.BRANCH_ID%TYPE;',
'    l_opd_visit_count   PLS_INTEGER;',
'    l_doctor_count      PLS_INTEGER;',
'    l_cart_count        PLS_INTEGER;',
'    l_other_owner       PLS_INTEGER;',
'    l_invalid_services  PLS_INTEGER;',
'    l_opd_visit_id      HMS_OPD_VISIT.VISIT_ID%TYPE;',
'    l_collection_at     TIMESTAMP;',
'    l_discount          NUMBER := NVL(TO_NUMBER(:P50_DISCOUNT_AMOUNT), 0);',
'    l_paid_amount       NUMBER := NVL(TO_NUMBER(:P50_PAID_AMOUNT), 0);',
'    l_bill_due          NUMBER;',
'    l_bill_paid         NUMBER;',
'    l_receipt_id        NUMBER;',
'BEGIN',
'    :P50_PRINT_ORDER_ID := NULL;',
'    IF :P50_PATIENT_ID IS NULL OR NOT REGEXP_LIKE(:P50_PATIENT_ID, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20054, ''Select a patient first.'');',
'    END IF;',
'    IF NOT REGEXP_LIKE(TRIM(:P50_COLLECTION_AT), ''^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}$'') THEN',
'        RAISE_APPLICATION_ERROR(-20404, ''Enter collection date/time as YYYY-MM-DD HH24:MI.'');',
'    END IF;',
'    l_collection_at := TO_TIMESTAMP(:P50_COLLECTION_AT, ''YYYY-MM-DD HH24:MI'');',
'    IF l_discount < 0 OR l_paid_amount < 0 THEN',
'        RAISE_APPLICATION_ERROR(-20405, ''Discount and payment amounts cannot be negative.'');',
'    END IF;',
'    IF :P50_PAYMENT_MODE NOT IN (''CASH'', ''CARD'', ''BKASH'', ''CREDIT'') THEN',
'        RAISE_APPLICATION_ERROR(-20406, ''Choose Cash, Card, bKash or Credit.'');',
'    END IF;',
'    IF :P50_PAYMENT_MODE = ''CREDIT'' AND l_paid_amount > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20407, ''Credit orders cannot record a payment amount.'');',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_patient_count',
'      FROM HMS_PATIENT',
'     WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'       AND BRANCH_ID = :G_BRANCH_ID',
'       AND IS_ACTIVE = ''Y'';',
'    IF l_patient_count <> 1 THEN',
'        RAISE_APPLICATION_ERROR(-20061, ''Select an active patient from this branch.'');',
'    END IF;',
'',
'    SELECT COUNT(*), MAX(ADMISSION_ID), MAX(BRANCH_ID)',
'      INTO l_ipd_count, l_ipd_admission_id, l_ipd_branch_id',
'      FROM HMS_IPD_ADMISSION',
'     WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'       AND IS_ACTIVE = ''Y''',
'       AND ADMISSION_STATUS IN (''ADMITTED'', ''DISCHARGE_INITIATED'');',
'    IF l_ipd_count > 1 THEN',
'        RAISE_APPLICATION_ERROR(-20057, ''Multiple current admissions found. Ask IPD staff to resolve the duplicate records.'');',
'    ELSIF l_ipd_count = 1 THEN',
'        IF l_ipd_branch_id <> :G_BRANCH_ID THEN',
'            RAISE_APPLICATION_ERROR(-20058, ''This patient is admitted at another branch. Switch to that branch first.'');',
'        ELSIF :P50_SOURCE <> ''IPD'' OR NVL(TO_NUMBER(:P50_ADMISSION_ID), -1) <> l_ipd_admission_id THEN',
'            RAISE_APPLICATION_ERROR(-20059, ''Reselect the patient to load the active IPD admission and keep source IPD.'');',
'        END IF;',
'    ELSIF :P50_SOURCE = ''IPD'' OR :P50_ADMISSION_ID IS NOT NULL THEN',
'        RAISE_APPLICATION_ERROR(-20060, ''There is no active IPD admission for this patient. Choose OPD, Emergency or External.'');',
'    END IF;',
'',
'    IF :P50_SOURCE = ''OPD'' AND :P50_OPD_VISIT_ID IS NOT NULL THEN',
'        SELECT COUNT(*) INTO l_opd_visit_count',
'          FROM HMS_OPD_VISIT',
'         WHERE VISIT_ID = TO_NUMBER(:P50_OPD_VISIT_ID)',
'           AND PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND BRANCH_ID = :G_BRANCH_ID',
'           AND VISIT_DATE = TRUNC(SYSDATE)',
'           AND IS_ACTIVE = ''Y''',
'           AND VISIT_STATUS IN (''WAITING'', ''IN_CONSULTATION'', ''COMPLETED'');',
'        IF l_opd_visit_count <> 1 THEN',
'            RAISE_APPLICATION_ERROR(-20064, ''The OPD visit is no longer active. Reselect the patient and retry.'');',
'        END IF;',
'        l_opd_visit_id := TO_NUMBER(:P50_OPD_VISIT_ID);',
'    END IF;',
'',
'    IF :P50_DOCTOR_ID IS NOT NULL THEN',
'        SELECT COUNT(*) INTO l_doctor_count',
'          FROM VW_LOV_DOCTOR',
'         WHERE R = TO_NUMBER(:P50_DOCTOR_ID)',
'           AND BRANCH_ID = :G_BRANCH_ID;',
'        IF l_doctor_count <> 1 THEN',
'            RAISE_APPLICATION_ERROR(-20065, ''Choose a referring clinician from this branch.'');',
'        END IF;',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_cart_count',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND C002 = TO_CHAR(:P50_PATIENT_ID)',
'       AND C003 = TO_CHAR(:G_BRANCH_ID);',
'    IF l_cart_count = 0 THEN',
'        RAISE_APPLICATION_ERROR(-20055, ''Add at least one test to the request.'');',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_other_owner',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (NVL(C002, ''#'') <> TO_CHAR(:P50_PATIENT_ID)',
'         OR NVL(C003, ''#'') <> TO_CHAR(:G_BRANCH_ID));',
'    IF l_other_owner > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20056, ''The request contains another patient or branch. Clear it before placing this order.'');',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_invalid_services',
'      FROM APEX_COLLECTIONS c',
'      LEFT JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'      LEFT JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'     WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (s.SERVICE_ID IS NULL',
'         OR NVL(s.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.CATEGORY_TYPE, ''#'') <> ''LAB''',
'         OR s.REPORTING_SECTION IS NULL',
'         OR NVL(TO_NUMBER(NULLIF(c.C004, '''')), 1) NOT BETWEEN 1 AND 999);',
'    IF l_invalid_services > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20062, ''One or more requested tests or quantities are invalid. Clear and reselect them.'');',
'    END IF;',
'',
'    :P50_ORDER_ID := PKG_LAB.create_order(',
'        p_branch_id => TO_NUMBER(:G_BRANCH_ID),',
'        p_patient_id => TO_NUMBER(:P50_PATIENT_ID),',
'        p_source => :P50_SOURCE,',
'        p_opd_visit_id => l_opd_visit_id,',
'        p_admission_id => TO_NUMBER(:P50_ADMISSION_ID),',
'        p_ref_doctor => TO_NUMBER(:P50_DOCTOR_ID),',
'        p_priority => :P50_PRIORITY,',
'        p_notes => :P50_NOTES,',
'        p_order_no => l_order_no,',
'        p_collection_at => l_collection_at',
'    );',
'',
'    FOR r IN (',
'        SELECT TO_NUMBER(C001) AS SERVICE_ID,',
'               NVL(TO_NUMBER(NULLIF(C004, '''')), 1) AS QUANTITY',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'           AND C002 = TO_CHAR(:P50_PATIENT_ID)',
'           AND C003 = TO_CHAR(:G_BRANCH_ID)',
'         ORDER BY SEQ_ID',
'    ) LOOP',
'        PKG_LAB.add_test(:P50_ORDER_ID, r.SERVICE_ID, 0, r.QUANTITY);',
'    END LOOP;',
'',
'    :P50_ORDER_NO := l_order_no;',
'    IF :P50_ADMISSION_ID IS NOT NULL THEN',
'        :P50_BILL_ID := PKG_IPD.get_ipd_bill_id(TO_NUMBER(:P50_ADMISSION_ID));',
'    ELSE',
'        SELECT MAX(BILL_ID) INTO :P50_BILL_ID',
'          FROM HMS_BILLING',
'         WHERE BILL_TYPE = ''LAB''',
'           AND REMARKS = l_order_no',
'           AND BRANCH_ID = :G_BRANCH_ID',
'           AND PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND IS_ACTIVE = ''Y''',
'           AND BILL_STATUS <> ''CANCELLED'';',
'    END IF;',
'    IF :P50_BILL_ID IS NULL THEN',
'        RAISE_APPLICATION_ERROR(-20063, ''The lab bill was not created. Check the billing setup before retrying.'');',
'    END IF;',
'',
'    IF l_discount > 0 THEN',
'        IF :P50_ADMISSION_ID IS NOT NULL THEN',
'            RAISE_APPLICATION_ERROR(-20409, ''Apply discounts to the shared IPD bill on the billing page.'');',
'        END IF;',
'        IF :P50_DISCOUNT_REASON IS NULL OR :G_EMPLOYEE_ID IS NULL THEN',
'            RAISE_APPLICATION_ERROR(-20408, ''A discount reason and authorized employee are required.'');',
'        END IF;',
'        PKG_BILLING.apply_discount(',
'            p_bill_id => TO_NUMBER(:P50_BILL_ID),',
'            p_amount => l_discount,',
'            p_reason => :P50_DISCOUNT_REASON,',
'            p_approved_by => TO_NUMBER(:G_EMPLOYEE_ID)',
'        );',
'    END IF;',
'',
'    IF l_paid_amount > 0 THEN',
'        l_receipt_id := PKG_BILLING.receive_payment(',
'            p_bill_id => TO_NUMBER(:P50_BILL_ID),',
'            p_amount => l_paid_amount,',
'            p_payment_mode => :P50_PAYMENT_MODE,',
'            p_cashier_id => TO_NUMBER(:G_EMPLOYEE_ID)',
'        );',
'    END IF;',
'',
'    SELECT DUE_AMOUNT, PAID_AMOUNT INTO l_bill_due, l_bill_paid',
'      FROM HMS_BILLING WHERE BILL_ID = TO_NUMBER(:P50_BILL_ID);',
'    UPDATE HMS_INVESTIGATION_ORDER',
'       SET PAYMENT_STATUS = CASE',
'            WHEN l_bill_due <= 0 THEN ''PAID''',
'            WHEN :P50_PAYMENT_MODE = ''CREDIT'' THEN ''CREDIT''',
'            WHEN l_bill_paid > 0 THEN ''PARTIAL''',
'            ELSE ''PENDING''',
'       END',
'     WHERE ORDER_ID = TO_NUMBER(:P50_ORDER_ID);',
'',
'    APEX_COLLECTION.TRUNCATE_COLLECTION(''P50_LAB_ORDER_LINES'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(50000000000000303)
,p_process_success_message=>'Lab order &P50_ORDER_NO. created.'
,p_internal_uid=>50000000000000601
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000602)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'ROUTE_AFTER_LAB_ORDER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_url VARCHAR2(4000);',
'BEGIN',
'    IF :P50_SAVE_AND_PRINT = ''Y'' THEN',
'        :P50_PRINT_ORDER_ID := TO_CHAR(:P50_ORDER_ID);',
'        l_url := APEX_PAGE.GET_URL(p_page => 50, p_request => ''PRINT_ORDER'');',
'    ELSIF :P50_ADMISSION_ID IS NOT NULL THEN',
'        l_url := APEX_PAGE.GET_URL(',
'            p_page => 43,',
'            p_items => ''P43_ADMISSION_ID'',',
'            p_values => TO_CHAR(:P50_ADMISSION_ID),',
'            p_clear_cache => ''43''',
'        );',
'    ELSE',
'        IF :P50_BILL_ID IS NULL THEN',
'            RAISE_APPLICATION_ERROR(-20063, ''The lab bill was not created.'');',
'        END IF;',
'        l_url := APEX_PAGE.GET_URL(',
'            p_page => 71,',
'            p_items => ''P71_BILL_ID'',',
'            p_values => TO_CHAR(:P50_BILL_ID),',
'            p_clear_cache => ''71''',
'        );',
'    END IF;',
'    APEX_UTIL.REDIRECT_URL(p_url => l_url);',
'    APEX_APPLICATION.STOP_APEX_ENGINE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_button_id=>wwv_flow_imp.id(50000000000000303)
,p_internal_uid=>50000000000000602
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000603)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET_LAB_ORDER_TOTALS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_test_count PLS_INTEGER := 0;',
'    l_gross NUMBER := 0;',
'    l_vat NUMBER := 0;',
'    l_discount NUMBER := 0;',
'    l_net NUMBER := 0;',
'    l_paid NUMBER := 0;',
'    l_due NUMBER := 0;',
'BEGIN',
'    SELECT COUNT(*),',
'           NVL(SUM(UNIT_RATE * QUANTITY), 0),',
'           NVL(SUM(ROUND(UNIT_RATE * QUANTITY * TAX_PERCENT / 100, 2)), 0)',
'      INTO l_test_count, l_gross, l_vat',
'      FROM (',
'            SELECT FN_GET_SERVICE_RATE(',
'                       s.SERVICE_ID,',
'                       :G_BRANCH_ID,',
'                       NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'                       CASE WHEN :P50_SOURCE = ''EMERGENCY'' OR :P50_PRIORITY = ''STAT''',
'                            THEN ''Y'' ELSE ''N'' END) AS UNIT_RATE,',
'                   NVL(TO_NUMBER(NULLIF(c.C004, '''')), 1) AS QUANTITY,',
'                   CASE WHEN s.TAX_APPLICABLE = ''Y'' THEN NVL(s.TAX_PERCENT, 0) ELSE 0 END AS TAX_PERCENT',
'              FROM APEX_COLLECTIONS c',
'              JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'              JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
'             WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'               AND c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'               AND c.C003 = TO_CHAR(:G_BRANCH_ID)',
'           );',
'',
'    l_discount := NVL(TO_NUMBER(:P50_DISCOUNT_AMOUNT), 0);',
'    l_paid := NVL(TO_NUMBER(:P50_PAID_AMOUNT), 0);',
'    APEX_JSON.OPEN_OBJECT;',
'    IF l_discount < 0 OR l_discount > l_gross THEN',
'        APEX_JSON.WRITE(''ok'', ''N'');',
'        APEX_JSON.WRITE(''message'', ''Discount must be between zero and the gross amount.'');',
'    ELSE',
'        IF :P50_PAYMENT_MODE = ''CREDIT'' THEN l_paid := 0; END IF;',
'        l_net := l_gross - l_discount + l_vat;',
'        l_due := GREATEST(l_net - l_paid, 0);',
'        APEX_JSON.WRITE(''ok'', ''Y'');',
'        APEX_JSON.WRITE(''test_count'', l_test_count);',
'        APEX_JSON.WRITE(''gross'', l_gross);',
'        APEX_JSON.WRITE(''discount'', l_discount);',
'        APEX_JSON.WRITE(''net'', l_net);',
'        APEX_JSON.WRITE(''paid'', l_paid);',
'        APEX_JSON.WRITE(''due'', l_due);',
'    END IF;',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000603
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000604)
,p_process_sequence=>20
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'REMOVE_LAB_ORDER_LINE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_seq_id NUMBER;',
'    l_exists PLS_INTEGER;',
'BEGIN',
'    IF NOT REGEXP_LIKE(APEX_APPLICATION.G_X01, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20066, ''Invalid order line. Refresh the page and try again.'');',
'    END IF;',
'    l_seq_id := TO_NUMBER(APEX_APPLICATION.G_X01);',
'',
'    SELECT COUNT(*)',
'      INTO l_exists',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND SEQ_ID = l_seq_id',
'       AND C002 = TO_CHAR(:P50_PATIENT_ID)',
'       AND C003 = TO_CHAR(:G_BRANCH_ID);',
'    IF l_exists = 1 THEN',
'        APEX_COLLECTION.DELETE_MEMBER(''P50_LAB_ORDER_LINES'', l_seq_id);',
'    END IF;',
'',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000604
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000605)
,p_process_sequence=>30
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CLEAR_LAB_ORDER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF APEX_COLLECTION.COLLECTION_EXISTS(''P50_LAB_ORDER_LINES'') THEN',
'        APEX_COLLECTION.TRUNCATE_COLLECTION(''P50_LAB_ORDER_LINES'');',
'    END IF;',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000605
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000606)
,p_process_sequence=>40
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'ADD_LAB_ORDER_LINE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_patient_id    NUMBER;',
'    l_service_id    NUMBER;',
'    l_quantity      NUMBER;',
'    l_patient_valid PLS_INTEGER;',
'    l_test_valid    PLS_INTEGER;',
'    l_duplicate_seq NUMBER;',
'    l_existing_qty  NUMBER;',
'    l_other_owner   PLS_INTEGER;',
'    l_added         VARCHAR2(1) := ''N'';',
'BEGIN',
'    IF APEX_APPLICATION.G_X01 IS NULL OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X01, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20051, ''Select the patient before adding a lab test.'');',
'    END IF;',
'    IF APEX_APPLICATION.G_X02 IS NULL OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X02, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20050, ''Search for and select a lab test first.'');',
'    END IF;',
'    IF APEX_APPLICATION.G_X03 IS NULL OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X03, ''^[1-9][0-9]{0,2}$'') THEN',
'        RAISE_APPLICATION_ERROR(-20402, ''Quantity must be a whole number from 1 to 999.'');',
'    END IF;',
'',
'    l_patient_id := TO_NUMBER(APEX_APPLICATION.G_X01);',
'    l_service_id := TO_NUMBER(APEX_APPLICATION.G_X02);',
'    l_quantity := TO_NUMBER(APEX_APPLICATION.G_X03);',
'',
'    SELECT COUNT(*) INTO l_patient_valid',
'      FROM HMS_PATIENT',
'     WHERE PATIENT_ID = l_patient_id AND BRANCH_ID = :G_BRANCH_ID AND IS_ACTIVE = ''Y'';',
'    IF l_patient_valid <> 1 THEN',
'        RAISE_APPLICATION_ERROR(-20061, ''Select an active patient from this branch.'');',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_test_valid',
'      FROM HMS_SERVICE_MASTER s',
'      JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID',
'     WHERE s.SERVICE_ID = l_service_id',
'       AND s.IS_ACTIVE = ''Y''',
'       AND c.IS_ACTIVE = ''Y''',
'       AND s.REPORTING_SECTION IS NOT NULL',
'       AND c.CATEGORY_TYPE = ''LAB'';',
'    IF l_test_valid <> 1 THEN',
'        RAISE_APPLICATION_ERROR(-20052, ''This service is not an active laboratory test.'');',
'    END IF;',
'',
'    IF NOT APEX_COLLECTION.COLLECTION_EXISTS(''P50_LAB_ORDER_LINES'') THEN',
'        APEX_COLLECTION.CREATE_COLLECTION(''P50_LAB_ORDER_LINES'');',
'    END IF;',
'    SELECT COUNT(*) INTO l_other_owner',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (NVL(C002, ''#'') <> TO_CHAR(l_patient_id) OR NVL(C003, ''#'') <> TO_CHAR(:G_BRANCH_ID));',
'    IF l_other_owner > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20053, ''The current request belongs to another patient or branch. Clear it before starting a new request.'');',
'    END IF;',
'',
'    BEGIN',
'        SELECT SEQ_ID, NVL(TO_NUMBER(NULLIF(C004, '''')), 1)',
'          INTO l_duplicate_seq, l_existing_qty',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'           AND C001 = TO_CHAR(l_service_id)',
'           AND C002 = TO_CHAR(l_patient_id)',
'           AND C003 = TO_CHAR(:G_BRANCH_ID);',
'        IF l_existing_qty + l_quantity > 999 THEN',
'            RAISE_APPLICATION_ERROR(-20402, ''Combined test quantity cannot exceed 999.'');',
'        END IF;',
'        APEX_COLLECTION.UPDATE_MEMBER_ATTRIBUTE(',
'            p_collection_name => ''P50_LAB_ORDER_LINES'',',
'            p_seq => l_duplicate_seq,',
'            p_attr_number => 4,',
'            p_attr_value => TO_CHAR(l_existing_qty + l_quantity)',
'        );',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            APEX_COLLECTION.ADD_MEMBER(',
'                p_collection_name => ''P50_LAB_ORDER_LINES'',',
'                p_c001 => TO_CHAR(l_service_id),',
'                p_c002 => TO_CHAR(l_patient_id),',
'                p_c003 => TO_CHAR(:G_BRANCH_ID),',
'                p_c004 => TO_CHAR(l_quantity)',
'            );',
'            l_added := ''Y'';',
'    END;',
'',
'    :P50_PATIENT_ID := TO_CHAR(l_patient_id);',
'    :P50_TEST_PICK := NULL;',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''added'', l_added);',
'    APEX_JSON.WRITE(''quantity'', CASE WHEN l_added = ''Y'' THEN l_quantity ELSE l_existing_qty + l_quantity END);',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000606
);

wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000607)
,p_process_sequence=>50
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'UPDATE_LAB_ORDER_QTY'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_seq_id NUMBER;',
'    l_delta NUMBER;',
'    l_patient_id NUMBER;',
'    l_branch_id NUMBER;',
'    l_current_qty NUMBER;',
'    l_new_qty NUMBER;',
'BEGIN',
'    IF APEX_APPLICATION.G_X01 IS NULL OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X01, ''^[0-9]+$'')',
'       OR APEX_APPLICATION.G_X02 IS NULL OR APEX_APPLICATION.G_X02 NOT IN (''-1'', ''1'') THEN',
'        RAISE_APPLICATION_ERROR(-20403, ''Invalid quantity change. Refresh the order and try again.'');',
'    END IF;',
'    IF :P50_PATIENT_ID IS NULL OR NOT REGEXP_LIKE(:P50_PATIENT_ID, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20403, ''Select the patient before editing a test quantity.'');',
'    END IF;',
'',
'    l_seq_id := TO_NUMBER(APEX_APPLICATION.G_X01);',
'    l_delta := TO_NUMBER(APEX_APPLICATION.G_X02);',
'    l_patient_id := TO_NUMBER(:P50_PATIENT_ID);',
'    l_branch_id := TO_NUMBER(:G_BRANCH_ID);',
'',
'    SELECT NVL(TO_NUMBER(NULLIF(C004, '''')), 1)',
'      INTO l_current_qty',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND SEQ_ID = l_seq_id',
'       AND C002 = TO_CHAR(l_patient_id)',
'       AND C003 = TO_CHAR(l_branch_id);',
'    l_new_qty := l_current_qty + l_delta;',
'    IF l_new_qty < 1 THEN l_new_qty := 1; END IF;',
'    IF l_new_qty > 999 THEN',
'        RAISE_APPLICATION_ERROR(-20402, ''Quantity cannot exceed 999.'');',
'    END IF;',
'',
'    APEX_COLLECTION.UPDATE_MEMBER_ATTRIBUTE(',
'        p_collection_name => ''P50_LAB_ORDER_LINES'',',
'        p_seq => l_seq_id,',
'        p_attr_number => 4,',
'        p_attr_value => TO_CHAR(l_new_qty)',
'    );',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''quantity'', l_new_qty);',
'    APEX_JSON.CLOSE_OBJECT;',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RAISE_APPLICATION_ERROR(-20403, ''The selected request line is no longer available.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000607
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000608)
,p_process_sequence=>60
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET_LAB_TEST_DETAILS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_patient_id NUMBER;',
'    l_service_id NUMBER;',
'    l_name HMS_SERVICE_MASTER.SERVICE_NAME%TYPE;',
'    l_department HMS_SERVICE_CATEGORY.CATEGORY_NAME%TYPE;',
'    l_sample HMS_SERVICE_MASTER.SAMPLE_TYPE%TYPE;',
'    l_rate NUMBER;',
'BEGIN',
'    IF APEX_APPLICATION.G_X01 IS NULL OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X01, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20050, ''Select an active laboratory test.'');',
'    END IF;',
'    IF :P50_PATIENT_ID IS NULL OR NOT REGEXP_LIKE(:P50_PATIENT_ID, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20051, ''Select the patient before choosing a test.'');',
'    END IF;',
'    l_patient_id := TO_NUMBER(:P50_PATIENT_ID);',
'    l_service_id := TO_NUMBER(APEX_APPLICATION.G_X01);',
'',
'    SELECT s.SERVICE_NAME, c.CATEGORY_NAME, NVL(s.SAMPLE_TYPE, ''Not configured''),',
'           FN_GET_SERVICE_RATE(s.SERVICE_ID, :G_BRANCH_ID, NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'               CASE WHEN :P50_SOURCE = ''EMERGENCY'' OR :P50_PRIORITY = ''STAT'' THEN ''Y'' ELSE ''N'' END)',
'      INTO l_name, l_department, l_sample, l_rate',
'      FROM HMS_SERVICE_MASTER s',
'      JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID',
'      JOIN HMS_PATIENT p ON p.PATIENT_ID = l_patient_id',
'     WHERE s.SERVICE_ID = l_service_id',
'       AND s.IS_ACTIVE = ''Y''',
'       AND c.IS_ACTIVE = ''Y''',
'       AND c.CATEGORY_TYPE = ''LAB''',
'       AND s.REPORTING_SECTION IS NOT NULL',
'       AND p.BRANCH_ID = :G_BRANCH_ID',
'       AND p.IS_ACTIVE = ''Y'';',
'',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''details'', l_name || '' | '' || l_department || '' | '' || l_sample || '' | Tk '' || TO_CHAR(l_rate, ''FM999G999G990D00''));',
'    APEX_JSON.WRITE(''rate'', l_rate);',
'    APEX_JSON.CLOSE_OBJECT;',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RAISE_APPLICATION_ERROR(-20052, ''The selected service is not an active lab test for this branch.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000608
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000609)
,p_process_sequence=>70
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'START_NEW_LAB_ORDER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF APEX_COLLECTION.COLLECTION_EXISTS(''P50_LAB_ORDER_LINES'') THEN',
'        APEX_COLLECTION.TRUNCATE_COLLECTION(''P50_LAB_ORDER_LINES'');',
'    END IF;',
'    APEX_UTIL.SET_SESSION_STATE(''P50_PRINT_ORDER_ID'', NULL);',
'    APEX_UTIL.SET_SESSION_STATE(''P50_ORDER_ID'', NULL);',
'    APEX_UTIL.SET_SESSION_STATE(''P50_ORDER_NO'', NULL);',
'    APEX_UTIL.SET_SESSION_STATE(''P50_BILL_ID'', NULL);',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''current_time'', TO_CHAR(SYSDATE, ''YYYY-MM-DD HH24:MI''));',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000609
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000610)
,p_process_sequence=>80
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CLEAR_PRINT_MODE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    APEX_UTIL.SET_SESSION_STATE(''P50_PRINT_ORDER_ID'', NULL);',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000610
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
