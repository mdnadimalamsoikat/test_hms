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
'function refreshLabCart() {',
'  apex.region(''test_cart'').refresh();',
'  apex.region(''cart_summary'').refresh();',
'}',
'function removeLabCartItem(seqId) {',
'  apex.message.confirm(''Remove this test from the basket?'', function (ok) {',
'    if (!ok) return;',
'',
'    apex.server.process(''REMOVE_LAB_CART'', { x01: seqId }, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''The test could not be removed from the basket.'');',
'          return;',
'        }',
'        refreshLabCart();',
'        apex.message.showPageSuccess(''Test removed from basket.'');',
'      },',
'      error: function () {',
'        apex.message.alert(''The test could not be removed from the basket.'');',
'      }',
'    });',
'  });',
'}',
'function clearLabCart() {',
'  apex.message.confirm(''Clear all tests from the basket?'', function (ok) {',
'    if (!ok) return;',
'',
'    apex.server.process(''CLEAR_LAB_CART'', {}, {',
'      dataType: ''json'',',
'      success: function (data) {',
'        if (!data || data.ok !== ''Y'') {',
'          apex.message.alert(''The basket could not be cleared.'');',
'          return;',
'        }',
'        refreshLabCart();',
'        apex.message.showPageSuccess(''Basket cleared.'');',
'      },',
'      error: function () {',
'        apex.message.alert(''The basket could not be cleared.'');',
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
 p_id=>wwv_flow_imp.id(10719463321082103)
,p_plug_name=>'Patient & Admission'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>12
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10719523995082104)
,p_name=>'Patient Summary'
,p_region_name=>'patient_summary'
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
'       REGEXP_REPLACE(',
'           TRIM(p.FIRST_NAME || '' '' || p.MIDDLE_NAME || '' '' || p.LAST_NAME),',
'           '' +'', '' '') AS PATIENT_NAME,',
'       p.GENDER,',
'       FN_CALCULATE_AGE(p.DATE_OF_BIRTH) AS AGE,',
'       p.PATIENT_CATEGORY,',
'       p.PHONE_PRIMARY',
'  FROM HMS_PATIENT p',
' WHERE p.PATIENT_ID = :P50_PATIENT_ID',
'   AND p.BRANCH_ID = :G_BRANCH_ID',
'   AND p.IS_ACTIVE = ''Y'''))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PATIENT_ID'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720000875082109)
,p_query_column_id=>1
,p_column_alias=>'MRN'
,p_column_display_sequence=>10
,p_column_heading=>'Mrn'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720133933082110)
,p_query_column_id=>2
,p_column_alias=>'PATIENT_NAME'
,p_column_display_sequence=>20
,p_column_heading=>'Patient Name'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720205954082111)
,p_query_column_id=>3
,p_column_alias=>'GENDER'
,p_column_display_sequence=>30
,p_column_heading=>'Gender'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720321421082112)
,p_query_column_id=>4
,p_column_alias=>'AGE'
,p_column_display_sequence=>40
,p_column_heading=>'Age'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720432662082113)
,p_query_column_id=>5
,p_column_alias=>'PATIENT_CATEGORY'
,p_column_display_sequence=>50
,p_column_heading=>'Patient Category'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10720574350082114)
,p_query_column_id=>6
,p_column_alias=>'PHONE_PRIMARY'
,p_column_display_sequence=>60
,p_column_heading=>'Phone Primary'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10719683489082105)
,p_plug_name=>'Test Picker'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>30
,p_plug_grid_column_span=>8
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10719704722082106)
,p_plug_name=>'Order Info'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_grid_column_span=>4
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10722936317082138)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>70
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
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10783033949505802)
,p_name=>'Test Basket'
,p_region_name=>'test_cart'
,p_template=>4072358936313175081
,p_display_sequence=>50
,p_grid_column_span=>12
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.SEQ_ID AS REMOVE_ID,',
'       p.MRN AS CART_MRN,',
'       CASE WHEN c.C002 = TO_CHAR(:P50_PATIENT_ID)',
'            THEN ''Current patient''',
unistr('            ELSE ''Different patient \2014 clear basket'''),
'       END AS CART_OWNER_STATUS,',
'       cat.CATEGORY_NAME,',
'       s.SERVICE_CODE,',
'       s.SERVICE_NAME,',
'       CASE WHEN s.SAMPLE_REQUIRED = ''Y''',
'            THEN NVL(s.SAMPLE_TYPE, ''Specimen setup needed'')',
'            ELSE ''No specimen''',
'       END AS SPECIMEN,',
'       CASE WHEN s.SAMPLE_REQUIRED = ''Y''',
'            THEN NVL(s.SAMPLE_CONTAINER_TYPE, ''Tube setup needed'')',
'            ELSE ''N/A''',
'       END AS TUBE,',
'       s.TURN_AROUND_TIME AS TAT,',
'       FN_GET_SERVICE_RATE(',
'           s.SERVICE_ID, :G_BRANCH_ID, NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'           CASE WHEN :P50_PRIORITY = ''STAT'' OR :P50_SOURCE = ''EMERGENCY''',
'                THEN ''Y'' ELSE ''N'' END',
'       ) AS UNIT_RATE',
'  FROM APEX_COLLECTIONS c',
'  JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'  JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'  JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
' WHERE c.COLLECTION_NAME = ''P50_LAB_CART''',
' ORDER BY c.SEQ_ID'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PATIENT_ID,P50_SOURCE,P50_PRIORITY'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783115086505803)
,p_query_column_id=>1
,p_column_alias=>'REMOVE_ID'
,p_column_display_sequence=>10
,p_column_link=>'javascript:removeLabCartItem(#REMOVE_ID#);'
,p_column_linktext=>'Remove'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783220795505804)
,p_query_column_id=>2
,p_column_alias=>'CART_MRN'
,p_column_display_sequence=>20
,p_column_heading=>'Cart Mrn'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783377926505805)
,p_query_column_id=>3
,p_column_alias=>'CART_OWNER_STATUS'
,p_column_display_sequence=>30
,p_column_heading=>'Cart Owner Status'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783496844505806)
,p_query_column_id=>4
,p_column_alias=>'CATEGORY_NAME'
,p_column_display_sequence=>40
,p_column_heading=>'Category Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783587856505807)
,p_query_column_id=>5
,p_column_alias=>'SERVICE_CODE'
,p_column_display_sequence=>50
,p_column_heading=>'Service Code'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783686501505808)
,p_query_column_id=>6
,p_column_alias=>'SERVICE_NAME'
,p_column_display_sequence=>60
,p_column_heading=>'Service Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783761503505809)
,p_query_column_id=>7
,p_column_alias=>'SPECIMEN'
,p_column_display_sequence=>70
,p_column_heading=>'Specimen'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783813226505810)
,p_query_column_id=>8
,p_column_alias=>'TUBE'
,p_column_display_sequence=>80
,p_column_heading=>'Tube'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10783904931505811)
,p_query_column_id=>9
,p_column_alias=>'TAT'
,p_column_display_sequence=>90
,p_column_heading=>'Tat'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10784028422505812)
,p_query_column_id=>10
,p_column_alias=>'UNIT_RATE'
,p_column_display_sequence=>100
,p_column_heading=>'Unit Rate'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10784189295505813)
,p_name=>'Basket Summary'
,p_region_name=>'cart_summary'
,p_template=>4072358936313175081
,p_display_sequence=>60
,p_grid_column_span=>12
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COUNT(*) AS TEST_COUNT,',
'       NVL(SUM(FN_GET_SERVICE_RATE(',
'           s.SERVICE_ID, :G_BRANCH_ID, NVL(p.PATIENT_CATEGORY, ''GENERAL''),',
'           CASE WHEN :P50_PRIORITY = ''STAT'' OR :P50_SOURCE = ''EMERGENCY''',
'                THEN ''Y'' ELSE ''N'' END',
'       )), 0) AS GROSS_ESTIMATE',
'  FROM APEX_COLLECTIONS c',
'  JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'  JOIN HMS_PATIENT p ON p.PATIENT_ID = TO_NUMBER(c.C002)',
' WHERE c.COLLECTION_NAME = ''P50_LAB_CART'''))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_SOURCE,P50_PRIORITY'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10784258277505814)
,p_query_column_id=>1
,p_column_alias=>'TEST_COUNT'
,p_column_display_sequence=>10
,p_column_heading=>'Test Count'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10784350886505815)
,p_query_column_id=>2
,p_column_alias=>'GROSS_ESTIMATE'
,p_column_display_sequence=>20
,p_column_heading=>'Gross Estimate'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10784518510505817)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10722936317082138)
,p_button_name=>'CLEAR_BASKET'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Clear Basket'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10723037726082139)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10722936317082138)
,p_button_name=>'CREATE_ORDER'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Place Order'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-flask'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10723290945082141)
,p_branch_name=>'Non-IPD'
,p_branch_action=>'f?p=&APP_ID.:71:&SESSION.::&DEBUG.:71:P71_BILL_ID:&P50_BILL_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(10723037726082139)
,p_branch_sequence=>10
,p_branch_condition_type=>'ITEM_IS_NULL'
,p_branch_condition=>'P50_ADMISSION_ID'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10723321272082142)
,p_branch_name=>'IPD'
,p_branch_action=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.:43:P43_ADMISSION_ID:&P50_ADMISSION_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(10723037726082139)
,p_branch_sequence=>20
,p_branch_condition_type=>'ITEM_IS_NOT_NULL'
,p_branch_condition=>'P50_ADMISSION_ID'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10719890823082107)
,p_name=>'P50_PATIENT_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10719463321082103)
,p_prompt=>'Patient'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT D, R',
'  FROM VW_LOV_PATIENT',
' WHERE BRANCH_ID = :G_BRANCH_ID',
' ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Select patient -'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(10719974440082108)
,p_name=>'P50_ADMISSION_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10719463321082103)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10720898553082117)
,p_name=>'P50_SOURCE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_item_default=>'OPD'
,p_prompt=>'Source'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:OPD;OPD,IPD;IPD,Emergency;EMERGENCY,External;EXTERNAL'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10720987909082118)
,p_name=>'P50_PRIORITY'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_item_default=>'ROUTINE'
,p_prompt=>'Priority'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Routine;ROUTINE,Urgent;URGENT,STAT;STAT'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10721036918082119)
,p_name=>'P50_DOCTOR_ID'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_prompt=>'Referred by'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT D, R',
'  FROM VW_LOV_DOCTOR',
' WHERE BRANCH_ID = :G_BRANCH_ID',
' ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'R'
,p_cSize=>30
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10721237087082121)
,p_name=>'P50_NOTES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_prompt=>'Clinical Notes'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>2000
,p_cHeight=>5
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10721487966082123)
,p_name=>'P50_ORDER_ID'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10721521370082124)
,p_name=>'P50_ORDER_NO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10721631360082125)
,p_name=>'P50_BILL_ID'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(10719704722082106)
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10723549220082144)
,p_name=>'P50_IPD_STATUS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10719463321082103)
,p_prompt=>'Patient Type / Admission'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10723900963082148)
,p_name=>'P50_TEST_PICK'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10719683489082105)
,p_prompt=>'Search Lab Test'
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
,p_cSize=>30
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
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10722796708082136)
,p_validation_name=>'Source/admission match'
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
,p_error_message=>'Please select the current admission for an IPD order; if an admission is selected, the order source must be IPD.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10722869326082137)
,p_validation_name=>unistr('\2022 Validate Patient Current Admission')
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
'',
'    RETURN l_count = 1;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Selected admission is not active for this patient in this branch.'
,p_validation_condition=>'P50_ADMISSION_ID'
,p_validation_condition_type=>'ITEM_IS_NOT_NULL'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(10723670213082145)
,p_name=>'PATIENT_CHANGED'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_PATIENT_ID'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(10723700460082146)
,p_event_id=>wwv_flow_imp.id(10723670213082145)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count         PLS_INTEGER;',
'    l_patient_count PLS_INTEGER;',
'    l_admission_id  HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;',
'    l_branch_id    HMS_IPD_ADMISSION.BRANCH_ID%TYPE;',
'BEGIN',
'    :P50_ADMISSION_ID := NULL;',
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
unistr('        :P50_IPD_STATUS := ''No active admission \2014 OPD'';'),
'',
'        SELECT COUNT(*), MAX(ADMISSION_ID), MAX(BRANCH_ID)',
'          INTO l_count, l_admission_id, l_branch_id',
'          FROM HMS_IPD_ADMISSION',
'         WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'           AND IS_ACTIVE = ''Y''',
'           AND ADMISSION_STATUS IN (''ADMITTED'', ''DISCHARGE_INITIATED'');',
'',
'        IF l_count > 1 THEN',
'            RAISE_APPLICATION_ERROR(',
'                -20057,',
'                ''Multiple current admissions found. Ask IPD staff to resolve them.''',
'            );',
'        ELSIF l_count = 1 THEN',
'            IF l_branch_id <> :G_BRANCH_ID THEN',
'                RAISE_APPLICATION_ERROR(',
'                    -20058,',
'                    ''Patient is admitted at another branch. Switch branch first.''',
'                );',
'            END IF;',
'',
'            :P50_ADMISSION_ID := TO_CHAR(l_admission_id);',
'            :P50_SOURCE := ''IPD'';',
unistr('            :P50_IPD_STATUS := ''IPD \2014 active admission'';'),
'        END IF;',
'    END IF;',
'END;'))
,p_attribute_02=>'P50_PATIENT_ID'
,p_attribute_03=>'P50_ADMISSION_ID,P50_SOURCE,P50_IPD_STATUS'
,p_attribute_04=>'Y'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000001)
,p_event_id=>wwv_flow_imp.id(10723670213082145)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10719523995082104)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000002)
,p_event_id=>wwv_flow_imp.id(10723670213082145)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10783033949505802)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000003)
,p_event_id=>wwv_flow_imp.id(10723670213082145)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10784189295505813)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(10724030460082149)
,p_name=>'ADD_TEST_TO_BASKET'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_TEST_PICK'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(10724174559082150)
,p_event_id=>wwv_flow_imp.id(10724030460082149)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_valid         NUMBER;',
'    l_duplicate     NUMBER;',
'    l_other_patient NUMBER;',
'BEGIN',
'    IF :P50_TEST_PICK IS NOT NULL THEN',
'        IF :P50_PATIENT_ID IS NULL THEN',
'            RAISE_APPLICATION_ERROR(-20051, ''Select the patient before adding tests.'');',
'        END IF;',
'',
'        SELECT COUNT(*)',
'          INTO l_valid',
'          FROM HMS_SERVICE_MASTER s',
'          JOIN HMS_SERVICE_CATEGORY c ON c.CATEGORY_ID = s.CATEGORY_ID',
'         WHERE s.SERVICE_ID = TO_NUMBER(:P50_TEST_PICK)',
'           AND s.IS_ACTIVE = ''Y''',
'           AND c.IS_ACTIVE = ''Y''',
'           AND s.REPORTING_SECTION IS NOT NULL',
'           AND c.CATEGORY_TYPE = ''LAB'';',
'',
'        IF l_valid = 0 THEN',
'            RAISE_APPLICATION_ERROR(-20052, ''This is not an active lab test.'');',
'        END IF;',
'',
'        IF NOT APEX_COLLECTION.COLLECTION_EXISTS(''P50_LAB_CART'') THEN',
'            APEX_COLLECTION.CREATE_COLLECTION(''P50_LAB_CART'');',
'        END IF;',
'',
'        SELECT COUNT(*)',
'          INTO l_other_patient',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_CART''',
'           AND NVL(C002, ''#'') <> TO_CHAR(:P50_PATIENT_ID);',
'',
'        IF l_other_patient > 0 THEN',
'            RAISE_APPLICATION_ERROR(',
'                -20053,',
'                ''Basket belongs to another patient. Clear it before changing patient.''',
'            );',
'        END IF;',
'',
'        SELECT COUNT(*)',
'          INTO l_duplicate',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_CART''',
'           AND C001 = TO_CHAR(:P50_TEST_PICK);',
'',
'        IF l_duplicate = 0 THEN',
'            APEX_COLLECTION.ADD_MEMBER(',
'                p_collection_name => ''P50_LAB_CART'',',
'                p_c001 => TO_CHAR(:P50_TEST_PICK),',
'                p_c002 => TO_CHAR(:P50_PATIENT_ID)',
'            );',
'        END IF;',
'',
'        :P50_TEST_PICK := NULL;',
'    END IF;',
'END;'))
,p_attribute_02=>'P50_TEST_PICK,P50_PATIENT_ID'
,p_attribute_03=>'P50_TEST_PICK'
,p_attribute_04=>'Y'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000004)
,p_event_id=>wwv_flow_imp.id(10724030460082149)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10783033949505802)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000005)
,p_event_id=>wwv_flow_imp.id(10724030460082149)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10784189295505813)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(10784612841505818)
,p_name=>'CLEAR_LAB_BASKET'
,p_event_sequence=>40
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(10784518510505817)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(10784782157505819)
,p_event_id=>wwv_flow_imp.id(10784612841505818)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'clearLabCart();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000006)
,p_name=>'REFRESH_FOR_SOURCE'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_SOURCE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000007)
,p_event_id=>wwv_flow_imp.id(50000000000000006)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10783033949505802)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000008)
,p_event_id=>wwv_flow_imp.id(50000000000000006)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10784189295505813)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(50000000000000009)
,p_name=>'REFRESH_FOR_PRIORITY'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_PRIORITY'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000010)
,p_event_id=>wwv_flow_imp.id(50000000000000009)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10783033949505802)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(50000000000000011)
,p_event_id=>wwv_flow_imp.id(50000000000000009)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10784189295505813)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10723132320082140)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CREATE_LAB_ORDER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_no               VARCHAR2(30);',
'    l_count            NUMBER;',
'    l_other_patient    NUMBER;',
'    l_patient_valid    PLS_INTEGER;',
'    l_invalid_tests    PLS_INTEGER;',
'    l_ipd_count        PLS_INTEGER;',
'    l_ipd_admission_id HMS_IPD_ADMISSION.ADMISSION_ID%TYPE;',
'    l_ipd_branch_id    HMS_IPD_ADMISSION.BRANCH_ID%TYPE;',
'BEGIN',
'    IF :P50_PATIENT_ID IS NULL THEN',
'        RAISE_APPLICATION_ERROR(-20054, ''Select a patient first.'');',
'    END IF;',
'',
'    SELECT COUNT(*) INTO l_patient_valid',
'      FROM HMS_PATIENT',
'     WHERE PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID)',
'       AND BRANCH_ID = :G_BRANCH_ID',
'       AND IS_ACTIVE = ''Y'';',
'    IF l_patient_valid <> 1 THEN',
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
'        RAISE_APPLICATION_ERROR(-20057, ''Multiple current admissions found.'');',
'    ELSIF l_ipd_count = 1 THEN',
'        IF l_ipd_branch_id <> :G_BRANCH_ID THEN',
'            RAISE_APPLICATION_ERROR(-20058, ''Switch to the patient admission branch first.'');',
'        ELSIF :P50_SOURCE <> ''IPD''',
'           OR NVL(TO_NUMBER(:P50_ADMISSION_ID), -1) <> l_ipd_admission_id THEN',
'            RAISE_APPLICATION_ERROR(-20059, ''Reselect the patient to load the active IPD admission.'');',
'        END IF;',
'    ELSIF :P50_SOURCE = ''IPD'' OR :P50_ADMISSION_ID IS NOT NULL THEN',
'        RAISE_APPLICATION_ERROR(-20060, ''No active IPD admission exists for this patient.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_count',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_CART'';',
'',
'    IF l_count = 0 THEN',
'        RAISE_APPLICATION_ERROR(-20055, ''Add at least one test to the basket.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_invalid_tests',
'      FROM APEX_COLLECTIONS c',
'      LEFT JOIN HMS_SERVICE_MASTER s ON s.SERVICE_ID = TO_NUMBER(c.C001)',
'      LEFT JOIN HMS_SERVICE_CATEGORY cat ON cat.CATEGORY_ID = s.CATEGORY_ID',
'     WHERE c.COLLECTION_NAME = ''P50_LAB_CART''',
'       AND (s.SERVICE_ID IS NULL',
'         OR NVL(s.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.IS_ACTIVE, ''N'') <> ''Y''',
'         OR NVL(cat.CATEGORY_TYPE, ''#'') <> ''LAB''',
'         OR s.REPORTING_SECTION IS NULL);',
'    IF l_invalid_tests > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20062, ''One or more tests are no longer active lab services. Remove and reselect them.'');',
'    END IF;',
'',
'    SELECT COUNT(*)',
'      INTO l_other_patient',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_CART''',
'       AND NVL(C002, ''#'') <> TO_CHAR(:P50_PATIENT_ID);',
'',
'    IF l_other_patient > 0 THEN',
'        RAISE_APPLICATION_ERROR(-20056, ''Basket belongs to another patient. Clear it first.'');',
'    END IF;',
'',
'    :P50_ORDER_ID := PKG_LAB.create_order(',
'        :G_BRANCH_ID, :P50_PATIENT_ID, :P50_SOURCE, NULL, :P50_ADMISSION_ID,',
'        :P50_DOCTOR_ID, :P50_PRIORITY, :P50_NOTES, l_no',
'    );',
'',
'    FOR r IN (',
'        SELECT TO_NUMBER(C001) AS SERVICE_ID',
'          FROM APEX_COLLECTIONS',
'         WHERE COLLECTION_NAME = ''P50_LAB_CART''',
'         ORDER BY SEQ_ID',
'    ) LOOP',
'        PKG_LAB.add_test(:P50_ORDER_ID, r.SERVICE_ID);',
'    END LOOP;',
'',
'    :P50_ORDER_NO := l_no;',
'',
'    IF :P50_ADMISSION_ID IS NULL THEN',
'        SELECT MAX(BILL_ID)',
'          INTO :P50_BILL_ID',
'          FROM HMS_BILLING',
'         WHERE BILL_TYPE = ''LAB''',
'           AND REMARKS = l_no',
'           AND BRANCH_ID = :G_BRANCH_ID',
'           AND PATIENT_ID = TO_NUMBER(:P50_PATIENT_ID);',
'    END IF;',
'',
'    APEX_COLLECTION.TRUNCATE_COLLECTION(''P50_LAB_CART'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10723037726082139)
,p_process_success_message=>'Lab order &P50_ORDER_NO. created.'
,p_internal_uid=>10723132320082140
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10784477875505816)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'REMOVE_LAB_CART'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_seq_id NUMBER := TO_NUMBER(APEX_APPLICATION.G_X01);',
'    l_exists NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'      INTO l_exists',
'      FROM APEX_COLLECTIONS',
'     WHERE COLLECTION_NAME = ''P50_LAB_CART''',
'       AND SEQ_ID = l_seq_id;',
'',
'    IF l_exists = 1 THEN',
'        APEX_COLLECTION.DELETE_MEMBER(''P50_LAB_CART'', l_seq_id);',
'    END IF;',
'',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10784477875505816
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(50000000000000012)
,p_process_sequence=>30
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CLEAR_LAB_CART'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF APEX_COLLECTION.COLLECTION_EXISTS(''P50_LAB_CART'') THEN',
'        APEX_COLLECTION.TRUNCATE_COLLECTION(''P50_LAB_CART'');',
'    END IF;',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''ok'', ''Y'');',
'    APEX_JSON.CLOSE_OBJECT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>50000000000000012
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
