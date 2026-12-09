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
'function applyLabOrderTotals(data) {',
'  if (!data || data.ok !== ''Y'') return;',
'  var values = {',
'    tests: String(data.test_count || 0),',
'    gross: labMoney(data.gross || 0),',
'    vat: labMoney(data.vat || 0),',
'    total: labMoney(data.total || 0)',
'  };',
'  Object.keys(values).forEach(function (key) {',
'    var node = document.querySelector(''[data-lab-total="'' + key + ''"]'');',
'    if (node) node.textContent = values[key];',
'  });',
'}',
'function refreshLabOrderWorkspace() {',
'  var lines = apex.region(''order_lines'');',
'  if (lines) lines.refresh();',
'  apex.server.process(''GET_LAB_ORDER_TOTALS'', {',
'    pageItems: ''#P50_PATIENT_ID,#P50_SOURCE,#P50_PRIORITY''',
'  }, {',
'    dataType: ''json'',',
'    success: applyLabOrderTotals',
'  });',
'}',
'function addLabOrderLine() {',
'  var patientId = String(apex.item(''P50_PATIENT_ID'').getValue() || '''').trim();',
'  var testId = String(apex.item(''P50_TEST_PICK'').getValue() || '''').trim();',
'  if (!patientId) {',
'    apex.message.alert(''Select a patient before adding a lab test.'');',
'    return;',
'  }',
'  if (!/^\d+$/.test(patientId)) {',
'    apex.message.alert(''Please reselect the patient, then try again.'');',
'    return;',
'  }',
'  if (!testId || !/^\d+$/.test(testId)) {',
'    apex.message.alert(''Search for and select an active lab test first.'');',
'    return;',
'  }',
'',
'  // Pass the visible LOV return values explicitly; the callback validates and',
'  // synchronizes them into APEX session state before refreshing the basket.',
'  apex.server.process(''ADD_LAB_ORDER_LINE'', { x01: patientId, x02: testId }, {',
'    dataType: ''json'',',
'    success: function (data) {',
'      if (!data || data.ok !== ''Y'') {',
'        apex.message.alert(''The lab test could not be added to this request.'');',
'        return;',
'      }',
'      apex.item(''P50_TEST_PICK'').setValue('''');',
'      refreshLabOrderWorkspace();',
'      apex.message.showPageSuccess(data.added === ''Y''',
'        ? ''Test added to request.''',
'        : ''This test is already in the request.'');',
'    },',
'    error: function (jqXHR, textStatus, errorThrown) {',
'      console.error(''ADD_LAB_ORDER_LINE failed:'', textStatus, errorThrown, jqXHR && jqXHR.responseText);',
'      apex.message.alert(''Could not add the test. Reselect the patient and test, then try again.'');',
'    }',
'  });',
'}',
'function removeLabOrderLine(seqId) {',
'  apex.message.confirm(''Remove this test from the current lab request?'', function (ok) {',
'    if (!ok) return;',
'    apex.server.process(''REMOVE_LAB_ORDER_LINE'', { x01: seqId }, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''The selected test could not be removed.'');',
'          return;',
'        }',
'        refreshLabOrderWorkspace();',
'        apex.message.showPageSuccess(''Test removed from request.'');',
'      },',
'      error: function () {',
'        apex.message.alert(''The selected test could not be removed.'');',
'      }',
'    });',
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
'        apex.message.showPageSuccess(''Current lab request cleared.'');',
'      },',
'      error: function () {',
'        apex.message.alert(''The lab request could not be cleared.'');',
'      }',
'    });',
'  });',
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
,p_plug_grid_column_span=>12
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
,p_region_css_classes=>'hms-wide'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>12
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
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>true
,p_plug_grid_column_span=>8
,p_plug_source_type=>'NATIVE_STATIC'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Search the laboratory catalogue by test name or code. Add each requested test to the order; only active LAB services are available.'))
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000105)
,p_plug_name=>'Request Totals'
,p_region_name=>'order_summary'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_grid_column_span=>4
,p_plug_source_type=>'NATIVE_STATIC'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="hms-kpi-row">',
'  <div class="hms-kpi teal"><span class="hms-kpi-lbl">Tests in request</span><span class="hms-kpi-val" data-lab-total="tests" aria-live="polite">0</span></div>',
'  <div class="hms-kpi blue"><span class="hms-kpi-lbl">Gross before VAT</span><span class="hms-kpi-val">Tk <span data-lab-total="gross">0.00</span></span></div>',
'  <div class="hms-kpi orange"><span class="hms-kpi-lbl">Estimated VAT</span><span class="hms-kpi-val">Tk <span data-lab-total="vat">0.00</span></span></div>',
'  <div class="hms-kpi green"><span class="hms-kpi-lbl">Estimated total</span><span class="hms-kpi-val">Tk <span data-lab-total="total">0.00</span></span></div>',
'</div>',
'<div class="hms-note hms-note--info">',
'  <i class="fa fa-info-circle" aria-hidden="true"></i>',
'  <div><span class="hms-note-title">Order review</span><span>Estimates use the selected patient''s branch tariff and configured VAT. The cashier bill is authoritative; discounts are handled there.</span></div>',
'</div>'))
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
,p_region_css_classes=>'hms-wide'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>12
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH selected_tests AS (',
'    SELECT c.SEQ_ID AS REMOVE_ID,',
'           p.MRN AS CART_MRN,',
'           CASE WHEN c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'                  AND c.C003 = TO_CHAR(:G_BRANCH_ID)',
'                THEN ''Current patient / branch''',
'                ELSE ''Different patient or branch - clear request''',
'           END AS OWNER_STATUS,',
'           cat.CATEGORY_NAME,',
'           s.SERVICE_CODE,',
'           s.SERVICE_NAME,',
'           CASE WHEN s.SAMPLE_REQUIRED = ''Y''',
'                THEN NVL(s.SAMPLE_TYPE, ''Specimen setup needed'')',
'                ELSE ''No specimen required''',
'           END AS SPECIMEN,',
'           CASE WHEN s.SAMPLE_REQUIRED = ''Y''',
'                THEN NVL(s.SAMPLE_CONTAINER_TYPE, ''Container setup needed'')',
'                ELSE ''N/A''',
'           END AS CONTAINER_TYPE,',
'           NVL(s.TURN_AROUND_TIME, ''Not configured'') AS TURNAROUND,',
'           CASE WHEN c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'                  AND c.C003 = TO_CHAR(:G_BRANCH_ID)',
'                THEN FN_GET_SERVICE_RATE(',
'                         s.SERVICE_ID,',
'                         :G_BRANCH_ID,',
'                         NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'                         CASE WHEN :P50_SOURCE = ''EMERGENCY'' OR :P50_PRIORITY = ''STAT''',
'                              THEN ''Y'' ELSE ''N'' END)',
'                ELSE 0',
'           END AS UNIT_RATE,',
'           CASE WHEN s.TAX_APPLICABLE = ''Y'' THEN NVL(s.TAX_PERCENT, 0) ELSE 0 END AS TAX_PERCENT',
'      FROM APEX_COLLECTIONS c',
'      JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'      JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'      JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
'     WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
')',
'SELECT REMOVE_ID,',
'       CART_MRN,',
'       OWNER_STATUS,',
'       CATEGORY_NAME,',
'       SERVICE_CODE,',
'       SERVICE_NAME,',
'       SPECIMEN,',
'       CONTAINER_TYPE,',
'       TURNAROUND,',
'       UNIT_RATE,',
'       ROUND(UNIT_RATE * TAX_PERCENT / 100, 2) AS ESTIMATED_VAT,',
'       UNIT_RATE + ROUND(UNIT_RATE * TAX_PERCENT / 100, 2) AS ESTIMATED_TOTAL',
'  FROM selected_tests',
' ORDER BY REMOVE_ID'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PATIENT_ID,P50_SOURCE,P50_PRIORITY'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>50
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
 p_id=>wwv_flow_imp.id(50000000000000712)
,p_query_column_id=>2
,p_column_alias=>'CART_MRN'
,p_column_display_sequence=>20
,p_column_heading=>'Cart MRN'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000713)
,p_query_column_id=>3
,p_column_alias=>'OWNER_STATUS'
,p_column_display_sequence=>30
,p_column_heading=>'Patient check'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000714)
,p_query_column_id=>4
,p_column_alias=>'CATEGORY_NAME'
,p_column_display_sequence=>40
,p_column_heading=>'Section'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000715)
,p_query_column_id=>5
,p_column_alias=>'SERVICE_CODE'
,p_column_display_sequence=>50
,p_column_heading=>'Test code'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000716)
,p_query_column_id=>6
,p_column_alias=>'SERVICE_NAME'
,p_column_display_sequence=>60
,p_column_heading=>'Requested test'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000717)
,p_query_column_id=>7
,p_column_alias=>'SPECIMEN'
,p_column_display_sequence=>70
,p_column_heading=>'Specimen'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000718)
,p_query_column_id=>8
,p_column_alias=>'CONTAINER_TYPE'
,p_column_display_sequence=>80
,p_column_heading=>'Container'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000719)
,p_query_column_id=>9
,p_column_alias=>'TURNAROUND'
,p_column_display_sequence=>90
,p_column_heading=>'Target TAT'
,p_column_alignment=>'LEFT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000720)
,p_query_column_id=>10
,p_column_alias=>'UNIT_RATE'
,p_column_display_sequence=>100
,p_column_heading=>'Rate (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000721)
,p_query_column_id=>11
,p_column_alias=>'ESTIMATED_VAT'
,p_column_display_sequence=>110
,p_column_heading=>'VAT (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(50000000000000722)
,p_query_column_id=>12
,p_column_alias=>'ESTIMATED_TOTAL'
,p_column_display_sequence=>120
,p_column_heading=>'Estimate (Tk)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(50000000000000107)
,p_plug_name=>'Order Actions'
,p_region_name=>'order_actions'
,p_region_template_options=>'#DEFAULT#'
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
,p_button_image_alt=>'Clear request'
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
,p_button_image_alt=>'Place lab order'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-flask'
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
  'match_type', 'CONTAINS',
  'min_chars', '2')).to_clob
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
  'min_chars', '2')).to_clob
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
  'min_chars', '2')).to_clob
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
,p_attribute_01=>'refreshLabOrderWorkspace();'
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
,p_attribute_01=>'confirmClearLabOrder();'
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
,p_attribute_01=>'refreshLabOrderWorkspace();'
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
,p_attribute_01=>'refreshLabOrderWorkspace();'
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
'BEGIN',
'    IF :P50_PATIENT_ID IS NULL THEN',
'        RAISE_APPLICATION_ERROR(-20054, ''Select a patient first.'');',
'    END IF;',
'    SELECT COUNT(*)',
'      INTO l_patient_count',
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
'',
'    IF l_ipd_count > 1 THEN',
'        RAISE_APPLICATION_ERROR(-20057, ''Multiple current admissions found. Ask IPD staff to resolve the duplicate records.'');',
'    ELSIF l_ipd_count = 1 THEN',
'        IF l_ipd_branch_id <> :G_BRANCH_ID THEN',
'            RAISE_APPLICATION_ERROR(-20058, ''This patient is admitted at another branch. Switch to that branch first.'');',
'        ELSIF :P50_SOURCE <> ''IPD''',
'           OR NVL(TO_NUMBER(:P50_ADMISSION_ID), -1) <> l_ipd_admission_id THEN',
'            RAISE_APPLICATION_ERROR(-20059, ''Reselect the patient to load the active IPD admission and keep source IPD.'');',
'        END IF;',
'    ELSIF :P50_SOURCE = ''IPD'' OR :P50_ADMISSION_ID IS NOT NULL THEN',
'        RAISE_APPLICATION_ERROR(-20060, ''There is no active IPD admission for this patient. Choose OPD, Emergency or External.'');',
'    END IF;',
'',
'    IF :P50_SOURCE = ''OPD'' AND :P50_OPD_VISIT_ID IS NOT NULL THEN',
'        SELECT COUNT(*)',
'          INTO l_opd_visit_count',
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
'        SELECT COUNT(*)',
'          INTO l_doctor_count',
'          FROM VW_LOV_DOCTOR',
'         WHERE R = TO_NUMBER(:P50_DOCTOR_ID)',
'           AND BRANCH_ID = :G_BRANCH_ID;',
'        IF l_doctor_count <> 1 THEN',
'            RAISE_APPLICATION_ERROR(-20065, ''Choose a referring clinician from this branch.'');',
'        END IF;',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_cart_count',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND C002 = TO_CHAR(:P50_PATIENT_ID)',
'       AND C003 = TO_CHAR(:G_BRANCH_ID);',
'    IF l_cart_count = 0 THEN',
'        RAISE_APPLICATION_ERROR(-20055, ''Add at least one test to the request.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_other_owner',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (NVL(C002, ''#'') <> TO_CHAR(:P50_PATIENT_ID)',
'         OR NVL(C003, ''#'') <> TO_CHAR(:G_BRANCH_ID));',
'    IF l_other_owner > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20056, ''The request contains another patient or branch. Clear it before placing this order.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_invalid_services',
'      FROM APEX_COLLECTIONS c',
'      LEFT JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'      LEFT JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'     WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (s.SERVICE_ID IS NULL',
'         OR NVL(s.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.CATEGORY_TYPE, ''#'') <> ''LAB''',
'         OR s.REPORTING_SECTION IS NULL);',
'    IF l_invalid_services > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20062, ''One or more requested tests are no longer active laboratory services. Clear and reselect them.'');',
'    END IF;',
'',
'    :P50_ORDER_ID := PKG_LAB.create_order(',
'        :G_BRANCH_ID,',
'        :P50_PATIENT_ID,',
'        :P50_SOURCE,',
'        l_opd_visit_id,',
'        :P50_ADMISSION_ID,',
'        :P50_DOCTOR_ID,',
'        :P50_PRIORITY,',
'        :P50_NOTES,',
'        l_order_no',
'    );',
'',
'    FOR r IN (',
'        SELECT TO_NUMBER(C001) AS SERVICE_ID',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'           AND C002 = TO_CHAR(:P50_PATIENT_ID)',
'           AND C003 = TO_CHAR(:G_BRANCH_ID)',
'         ORDER BY SEQ_ID',
'    ) LOOP',
'        PKG_LAB.add_test(:P50_ORDER_ID, r.SERVICE_ID);',
'    END LOOP;',
'',
'    :P50_ORDER_NO := l_order_no;',
'    IF :P50_ADMISSION_ID IS NULL THEN',
'        SELECT MAX(BILL_ID)',
'          INTO :P50_BILL_ID',
'          FROM HMS_BILLING',
'         WHERE BILL_TYPE = ''LAB''',
'           AND REMARKS = l_order_no',
'           AND BRANCH_ID = :G_BRANCH_ID',
'           AND PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND IS_ACTIVE = ''Y''',
'           AND BILL_STATUS <> ''CANCELLED'';',
'        IF :P50_BILL_ID IS NULL THEN',
'            RAISE_APPLICATION_ERROR(-20063, ''The OPD lab bill was not created. Check the billing setup before retrying.'');',
'        END IF;',
'    END IF;',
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
'    IF :P50_ADMISSION_ID IS NOT NULL THEN',
'        l_url := APEX_PAGE.GET_URL(',
'            p_page => 43,',
'            p_items => ''P43_ADMISSION_ID'',',
'            p_values => TO_CHAR(:P50_ADMISSION_ID),',
'            p_clear_cache => ''43''',
'        );',
'    ELSE',
'        IF :P50_BILL_ID IS NULL THEN',
'            RAISE_APPLICATION_ERROR(-20063, ''The OPD lab bill was not created.'');',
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
'    l_test_count PLS_INTEGER;',
'    l_gross      NUMBER;',
'    l_vat        NUMBER;',
'    l_total      NUMBER;',
'BEGIN',
'    SELECT COUNT(*),',
'           NVL(SUM(UNIT_RATE), 0),',
'           NVL(SUM(ROUND(UNIT_RATE * TAX_PERCENT / 100, 2)), 0),',
'           NVL(SUM(UNIT_RATE + ROUND(UNIT_RATE * TAX_PERCENT / 100, 2)), 0)',
'      INTO l_test_count, l_gross, l_vat, l_total',
'      FROM (',
'            SELECT FN_GET_SERVICE_RATE(',
'                       s.SERVICE_ID,',
'                       :G_BRANCH_ID,',
'                       NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'                       CASE WHEN :P50_SOURCE = ''EMERGENCY'' OR :P50_PRIORITY = ''STAT''',
'                            THEN ''Y'' ELSE ''N'' END',
'                   ) AS UNIT_RATE,',
'                   CASE WHEN s.TAX_APPLICABLE = ''Y'' THEN NVL(s.TAX_PERCENT, 0) ELSE 0 END AS TAX_PERCENT',
'              FROM APEX_COLLECTIONS c',
'              JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'              JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
'             WHERE c.COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'               AND c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'               AND c.C003 = TO_CHAR(:G_BRANCH_ID)',
'           );',
'',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''test_count'', l_test_count);',
'    APEX_JSON.WRITE(''gross'', l_gross);',
'    APEX_JSON.WRITE(''vat'', l_vat);',
'    APEX_JSON.WRITE(''total'', l_total);',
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
'       AND SEQ_ID = l_seq_id;',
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
'    l_patient_valid PLS_INTEGER;',
'    l_test_valid    PLS_INTEGER;',
'    l_duplicate     PLS_INTEGER;',
'    l_other_owner   PLS_INTEGER;',
'    l_added         VARCHAR2(1) := ''N'';',
'BEGIN',
'    IF APEX_APPLICATION.G_X01 IS NULL',
'       OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X01, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20051, ''Select the patient before adding a lab test.'');',
'    END IF;',
'    IF APEX_APPLICATION.G_X02 IS NULL',
'       OR NOT REGEXP_LIKE(APEX_APPLICATION.G_X02, ''^[0-9]+$'') THEN',
'        RAISE_APPLICATION_ERROR(-20050, ''Search for and select a lab test first.'');',
'    END IF;',
'',
'    l_patient_id := TO_NUMBER(APEX_APPLICATION.G_X01);',
'    l_service_id := TO_NUMBER(APEX_APPLICATION.G_X02);',
'',
'    SELECT COUNT(*)',
'      INTO l_patient_valid',
'      FROM HMS_PATIENT',
'     WHERE PATIENT_ID = l_patient_id',
'       AND BRANCH_ID = :G_BRANCH_ID',
'       AND IS_ACTIVE = ''Y'';',
'    IF l_patient_valid <> 1 THEN',
'        RAISE_APPLICATION_ERROR(-20061, ''Select an active patient from this branch.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_test_valid',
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
'',
'    SELECT COUNT(*)',
'      INTO l_other_owner',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND (NVL(C002, ''#'') <> TO_CHAR(l_patient_id)',
'         OR NVL(C003, ''#'') <> TO_CHAR(:G_BRANCH_ID));',
'    IF l_other_owner > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20053, ''The current request belongs to another patient or branch. Clear it before starting a new request.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_duplicate',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_ORDER_LINES''',
'       AND C001 = TO_CHAR(l_service_id);',
'    IF l_duplicate = 0 THEN',
'        APEX_COLLECTION.ADD_MEMBER(',
'            p_collection_name => ''P50_LAB_ORDER_LINES'',',
'            p_c001 => TO_CHAR(l_service_id),',
'            p_c002 => TO_CHAR(l_patient_id),',
'            p_c003 => TO_CHAR(:G_BRANCH_ID)',
'        );',
'        l_added := ''Y'';',
'    END IF;',
'',
'    :P50_PATIENT_ID := TO_CHAR(l_patient_id);',
'    :P50_TEST_PICK := NULL;',
'',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.WRITE(''added'', l_added);',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000606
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
