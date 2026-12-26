# HMS Project — সব Forms/Pages, Code Inventory, Progress ও Master Prompt

**এই ফাইলের উদ্দেশ্য:** HMS project-এর সব APEX page/form scope, repository-তে থাকা code, এ পর্যন্ত নথিভুক্ত progress, কোন কাজ সত্যিই export-এ আছে আর কোনটি শুধু guide/plan—সব এক জায়গায় রাখা। নিচের copy-paste prompt ভবিষ্যৎ assistant-কে পুরো project context দেবে।

## Progress বোঝার নিয়ম

- **Export-এ আছে:** repository-র full APEX export-এ page/code পাওয়া গেছে। এটি live/production-এ import হয়েছে—তার প্রমাণ নয়।
- **DB script/code আছে:** repository-তে SQL/PLSQL file আছে। তা live schema-তে run বা compile হয়েছে—তার প্রমাণ নয়।
- **Guide-এ [x] / completed লেখা:** manual-এ কাজটি শেষ বলে চিহ্নিত; এই session-এ live APEX/Oracle খুলে independently verify করা হয়নি।
- **ব্যবহারকারীর report/screenshot:** user-এর আগের বর্ণনা বা screenshot; database-এ live query করা নয়।
- **[ ] / plan / unknown:** guide-এ অসম্পূর্ণ বা শুধু পরিকল্পিত; deployed বলে দাবি করা যাবে না.

---

## 1. “এ পর্যন্ত কী কী শেষ?” — প্রমাণ অনুযায়ী progress snapshot

### 1.1 Repository-তে প্রস্তুত database baseline

`HMS_PROJECT/README.md`-এ Phase 1–3-কে **“এই project” / complete** হিসেবে চিহ্নিত করা হয়েছে:

1. Schema/database foundation: sequences, 21 module table files (README-তে 122 tables), indexes ও master-data scripts।
2. Views, triggers, core shared functions।
3. Core package files: `PKG_PATIENT`, `PKG_OPD`, `PKG_IPD`, `PKG_BILLING`, `PKG_PHARMACY`, `PKG_AUTH`।

README-তে 122 tables, 21 modules, 6 core packages, 130+ triggers, 8 views-এর design/implementation count বলা আছে। **এটা repository/project README-র status; current Oracle database-এ সব script run, valid, seeded, tested—এমন live verification নয়.** `PKG_LAB`-এর source APEX support folder-এ আলাদা আছে.

### 1.2 Repository-র full APEX export-এ থাকা pages

`apexFile/f101.sql` full export-এ এই 7টি page আছে: **0, 1, 2, 10, 11, 12, 9999**। Export-এ Home/Dashboard, patient pages, login/change-password এবং shared APEX definitions/code আছে। এটাই checked-in full app export-এর নিশ্চিত সীমা; নিচের manual pages-কে এতে অন্তর্ভুক্ত ধরে নেওয়া যাবে না.

### 1.3 Guides-এ completed হিসেবে চিহ্নিত কিছু কাজ (live status অজানা)

`HMS_PROJECT/apex/pages/03_SPRINT3_SETUP.md`-এর checklist-এ `[x]` আছে:

- Department, Employee/Doctor (+ Doctor Schedule modal 912), Service + Lab Parameter + Reference Range, Ward/Bed, Medicine setup.
- `RECEPTION1` user create/login test.
- Role/permission পরিবর্তনে menu বদলানো, RECEPTION-এর Setup URL deny test.
- Guide-এ test data হিসেবে 3 department, 3 doctor/schedule, 26 service (11 LAB), 4 ward/36 bed, 20 medicine, 3 store লেখা আছে.

`03a_DEPARTMENT_STEP_BY_STEP.md`-এ Setup Page Group তৈরি বলা আছে। `03b_EMPLOYEE_STEP_BY_STEP.md` ও `03c_DOCTOR_STEP_BY_STEP.md`-এ prerequisites হিসেবে কিছু DB scripts/auto-code trigger run করা বলা আছে। এগুলো **guide-এর completion/prerequisite note**; current live app বা DB থেকে যাচাই করা হয়নি.

বিপরীতে, `01_SPRINT1_FOUNDATION.md`, `02_SPRINT2_PATIENT.md`, `04_SPRINT4_OPD.md`, `05_SPRINT5_BILLING.md`, `06_SPRINT6_IPD.md`, `07_SPRINT7_LAB.md`, `08_SPRINT8_PHARMACY.md`, `09_SPRINT9_REPORTS.md`-এর sprint checklist-এ অনেক কাজ `[ ]` অবস্থায় আছে। সুতরাং guide-এ procedure/test লেখা আছে মানেই সেই page/feature শেষ নয়.

### 1.4 Page 50 — user-reported UI progress বনাম repository code

- User-এর APEX screenshot-এ Page 50-এর ছয়টি **খালি region/layout** দেখা গেছে: `lab_header`, `patient_lookup`, `patient_card`, `test_search`, `selected_tests`, `order_summary`। এটুকু UI skeleton তৈরি/দেখা গেছে; lookup, test search, selected test grid, save/AJAX, database integration সম্পন্ন হয়েছে—এমন নিশ্চিত তথ্য নেই.
- `HMS_PROJECT/apex/f101_page_50.sql` আলাদা **supplemental legacy Page 50 export**। এটি full `apexFile/f101.sql`-এর অংশ নয়, এবং live app-এ import হয়েছে—এমন প্রমাণ নেই.
- Page 50 SQL-এ legacy HMS model-এর Lab Order Entry regions, `P50_*` items, JavaScript/Dynamic Actions/AJAX callbacks, collection-backed test basket, totals, save/print processes আছে. Static validation/checks হয়েছিল; Oracle APEX import + end-to-end live test হয়নি.
- User Page 50-ийг নতুন UI-first flow-তে rebuild করার সিদ্ধান্ত নিয়েছেন এবং আগের Page 50 backup করেছেন বলে আগের context-এ আছে। Page 50-কে Result Entry বা অন্য LIS feature-এর সঙ্গে মেশাবেন না. Result Entry আলাদা scope; user স্পষ্টভাবে না চাইলে সেটি implement নয়.

### 1.5 Overall status — সংক্ষেপে

| বিষয় | এখন পর্যন্ত নিশ্চিত/নথিভুক্ত অবস্থা | কী এখনও verify করতে হবে |
|---|---|---|
| Core DB | Repository-তে foundation, DDL, functions, packages, triggers, views, support scripts আছে; README Phase 1–3 completed বলে | Live schema-তে কোন scripts run/compile হয়েছে, invalid objects ও data seed |
| APEX app | Full export-এ 7টি page: 0,1,2,10,11,12,9999 | Live app-এর current export/version এবং app-এ অতিরিক্ত pages আছে কি না |
| Setup/Security | Sprint 3 guide কিছু কাজ `[x]` বলে; step-by-step manuals আছে | বর্তমান APEX app/DB-তে checklist-এর প্রতিটি feature সত্যিই কাজ করছে কি না |
| Patient/OPD/Billing/IPD/Lab/Pharmacy/Reports | অনেক বিস্তারিত build guides ও SQL/PLSQL examples আছে; অধিকাংশ sprint checklist `[ ]` | Page-by-page actual APEX completion, test, export |
| Page 50 | user screenshot-এ blank 6-region skeleton; আলাদা legacy SQL export আছে | নতুন schema অনুযায়ী items, AJAX, validation, save, print এবং test |
| Production/live state | কিছু status user report হিসেবে আছে | প্রত্যেক গুরুত্বপূর্ণ status live APEX/Oracle থেকে verify করা |

### 1.6 Working tree সতর্কতা

Repository-তে আগে থেকেই একাধিক modified/untracked file ছিল—README, APEX guides, CSS, database support/scripts, sync scripts এবং supplemental Page 50 SQL-সহ। এগুলোকে completed/deployed ধরে নেওয়া যাবে না, এবং user অনুমতি ছাড়া এগুলো overwrite, reset, stage, commit বা push করা যাবে না. এই inventory documentation; application/database code পরিবর্তনের অনুমতি নয়.

---

## 2. Full export-এ থাকা forms/pages — repo-verified

| Page | Export-এ নাম | কাজ |
|---:|---|---|
| 0 | Global Page | Shared application-wide elements/behavior |
| 1 | Home | Dashboard/KPI/chart/OPD queue area |
| 2 | Change Password | Password update |
| 10 | Patient Registration | Patient record create/edit form |
| 11 | Patient Search | Patient search/list/cards |
| 12 | Patient Profile | Patient profile/details |
| 9999 | Login Page | Custom login page |

`f101.sql`-এ page/component definitions থাকলেও live deployment, current session security, DB package validity, end-to-end behavior এই repository check থেকে প্রমাণ হয় না.

---

## 3. Manuals/build guides-এ থাকা সব page/form scope

নিচের page ID ও নাম `HMS_PROJECT/apex/pages/00_INDEX.md` এবং সংশ্লিষ্ট sprint manuals থেকে নেওয়া। এগুলো **manual/plan scope**, full export বা live deployment-এর দাবি নয়.

| Module | Pages/forms ও guide-এ বর্ণিত কাজ |
|---|---|
| Foundation / Authentication | 0 Global Page/shared behavior; 1 Dashboard; 2 Change Password; 9999 Login |
| Patient | 11 Patient Search; 10 Patient Registration/Edit; 12 Patient Profile/360° |
| Setup / Security | 90 Department list + 901 form; 91 Employee list + 911 form; 911-এ Doctor Info; 912 Doctor Schedule modal; 92 Service Master + 921 form/Lab parameters + 922 Reference Range modal; 93 Ward & Bed; 94 Medicine list + 941 form; 95 User Management + 951 form; 96 Role & Permission; 97 System Settings + 971 Config, 972 Document Number, 973 Lookup, 974 Hospital/Branch forms; 98 Audit Trail Viewer |
| Appointment / OPD | 30 Appointment Booking modal; 31 Appointment Calendar/List; 20 New OPD Visit; 21 OPD Queue; 211 Token TV; 3 Doctor Dashboard/My Patients; 22 Consultation/EMR; 23 Prescription Print |
| Billing / Cash | 70 Bills List; 701 Create Bill modal; 71 Bill Detail/Cashier; 72 Patient Account Statement; 73 Invoice/Money Receipt Print |
| IPD | 41 Bed Map; 40 Admission; 42 Currently Admitted Patients; 421 Bed Transfer modal; 43 IPD Patient Chart; 44 Medication Chart; 45 Discharge; 451 Discharge Summary Print |
| Lab / LIS | 50 Lab Order Entry; 51 Sample Collection; 511 Sample Label (guide/index-এ উল্লেখ); 54 Lab Worklist; 52 Result Entry; 53 Lab Report Print |
| Pharmacy | 61 Purchase Order; 62 GRN/Goods Receipt; 60 Pharmacy POS/Sale; 66 Pharmacy Receipt; 63 Stock Status; 64 Expiry Alert; 65 Sale Return. Index-এ 611/621/631/651 subpage/modal notation-ও আছে; exact hierarchy live export দিয়ে যাচাই করতে হবে. |
| Reports / MIS | 80 Daily Revenue/Collection; 81 OPD Summary; 82 IPD Occupancy; 83 Lab Statistics; 84 Pharmacy Sales; 85 Doctor-wise Revenue; 86 MIS Dashboard |
| Other modules | Pages 150–250 generic module template/roadmap + Go-Live checklist; page-by-page finished forms নয়. Database design-এ Radiology, OT, Blood Bank, Nursing, Diet, Insurance, Inventory, HR, Emergency, Mortuary-এর table areas আছে. |

**Page 52 Result Entry:** manual-এ design আছে, কিন্তু বর্তমান user-requested Page 50 Lab Entry কাজের সঙ্গে এটি এক করে ফেলা যাবে না; user আলাদা করে scope না বাড়ানো পর্যন্ত Result Entry নয়.

---

## 4. APEX forms/code patterns — repository manuals ও export-এ

### APEX components

- Page Designer pages, regions, Page Items, SQL LOVs, buttons, validations, computations, Dynamic Actions, page processes, authorization schemes, Classic/Interactive Reports, Interactive Grid, Faceted Search, modal forms, shared components.
- Common APEX JavaScript APIs: `apex.item`, `apex.jQuery`, `apex.server.process`, `apex.region(...).refresh()`, `apex.submit`, `apex.message`.
- Export/guide patterns: PL/SQL page process/package call, report SQL/LOV, AJAX callback/on-demand process, `APEX_COLLECTION` basket/cart, print page with HTML/CSS, authorization per page/action.
- Shared front-end files: `HMS_PROJECT/apex/static/hms.css`, `hms.min.css`, `hms.js`.

### Page 50 legacy export-এ দেখা code names (নতুন live schema-তে নিজে থেকে reuse নয়)

- Regions: patient/encounter, patient snapshot, order details, test catalog, order totals, requested tests, print content, order actions.
- Item family: `P50_PATIENT_ID`, `P50_SOURCE`, `P50_PRIORITY`, `P50_DOCTOR_ID`, `P50_TEST_PICK`, `P50_QUANTITY`, `P50_DISCOUNT_AMOUNT`, `P50_PAID_AMOUNT`, `P50_PAYMENT_MODE`, print/order/bill identifiersসহ অন্যান্য `P50_*` items.
- Dynamic Actions: `ADD_TEST_TO_REQUEST`, `CLEAR_CURRENT_REQUEST`, `SELECTED_LAB_TEST_CHANGED`, `SAVE_AND_PRINT_LAB_ORDER`.
- AJAX/on-demand processes: `GET_LAB_ORDER_TOTALS`, `GET_LAB_TEST_DETAILS`, `ADD_LAB_ORDER_LINE`, `UPDATE_LAB_ORDER_QTY`, `REMOVE_LAB_ORDER_LINE`, `CLEAR_LAB_ORDER`, `START_NEW_LAB_ORDER`, `CLEAR_PRINT_MODE`.
- Normal submit processes: `CREATE_LAB_ORDER`, `ROUTE_AFTER_LAB_ORDER`.
- Logic includes patient/encounter context, test quantity, selected-test basket, remove/update, totals/discount/payment preview, save/print routing, keyboard behavior, branch/ownership checks. এগুলো পুরোনো `HMS_*`/`PKG_LAB`/`PKG_BILLING` model; নতুন `LIS_*` schema-তে column/table match যাচাই ছাড়া ব্যবহার নয়.

### Page 50 UI-first skeleton (user screenshot/context)

| Static ID | Region | Grid |
|---|---|---:|
| `lab_header` | Lab Entry Header | 12 |
| `patient_lookup` | Patient Lookup | 4 |
| `patient_card` | Patient Information | 8 |
| `test_search` | Test Search | 5 |
| `selected_tests` | Selected Tests | 7 |
| `order_summary` | Order Summary | 12 |

পরের suggested controls/processes—`P50_CATEGORY`, `P50_PATIENT_SEARCH`, `FIND_PATIENT`, `P50_TEST_SEARCH`, `RESET_LAB_ENTRY`, `SAVE_LAB_ORDER`, patient card HTML, selected-test table, category placeholder/AJAX—screenshot-এ সম্পন্ন ছিল না; user এগুলো পরে করেছেন কি না জানা নেই. Proposed flow: category → patient/invoice lookup → patient info → test search → multiple tests → rate/qty/amount → total → explicit Save/Reset.

---

## 5. Database/PLSQL code inventory

### Main DB source folders/files

| Repository path | Source/code type |
|---|---|
| `HMS_PROJECT/database/01_sequences/create_all_sequences.sql` | Sequence definitions |
| `HMS_PROJECT/database/02_tables/01_core_tables.sql`–`21_audit_tables.sql`, `99_late_foreign_keys.sql` | Core/security/patient/service/appointment/OPD/IPD/lab/radiology/pharmacy/billing/inventory/HR/emergency/mortuary/audit table DDL + late FKs |
| `HMS_PROJECT/database/03_indexes/create_all_indexes.sql` | Indexes |
| `HMS_PROJECT/database/04_functions/create_all_functions.sql` | Shared functions/procedure |
| `HMS_PROJECT/database/05_packages/` | Core package specs/bodies |
| `HMS_PROJECT/database/06_triggers/` | Audit, admission/bed, billing cancel, pharmacy stock and auto-code triggers |
| `HMS_PROJECT/database/07_views/create_all_views.sql` | Main report/dashboard views |
| `HMS_PROJECT/database/08_master_data/` | Core, lookup, service, security, pharmacy/demo/lab and role/module seed scripts |
| `HMS_PROJECT/database/09_grants/grant_permissions.sql` | Grants |
| `HMS_PROJECT/database/10_test/01_sample_flow_test.sql` | Sample end-to-end DB flow test |
| `HMS_PROJECT/database/11_apex_support/` | APEX support, Lab package, views, pharmacy cart, lookup/ID fixes, appointment/OPD/Lab support SQL |
| `HMS_PROJECT/database/RUN_ALL.sql`, `VERIFY.sql`, `FIX_RECOMPILE.sql`, `DROP_ALL.sql` | Install, verify, recompile and destructive reset scripts; inspect before any execution |

### Packages, helpers, triggers, views

- Core packages: `PKG_AUTH`, `PKG_PATIENT`, `PKG_OPD`, `PKG_IPD`, `PKG_BILLING`, `PKG_PHARMACY`.
- Lab package: `PKG_LAB` in `database/11_apex_support/02_pkg_lab.sql`; APEX support package `PKG_APP_SESSION` in `01_apex_support.sql`.
- Shared functions/helpers in `04_functions/create_all_functions.sql`: `FN_CURRENT_USER`, `FN_GET_NEXT_NO`, `FN_CALCULATE_AGE`, `FN_GET_AVAILABLE_BEDS`, `FN_GET_PATIENT_DUE`, `FN_CALCULATE_DISCOUNT`, `FN_GET_SERVICE_RATE`, `FN_HASH_PASSWORD`, `PR_LOG_ERROR`.
- OPD support examples: `FN_OPD_IS_FOLLOWUP`, `FN_OPD_FEE`; `PR_SAVE_OPD_VITALS`, `PR_SAVE_OPD_CONSULTATION`, `PR_ADD_OPD_RX_LINE`, `PR_REMOVE_OPD_RX_LINE`, `PR_COMPLETE_OPD_VISIT`.
- Trigger examples in repo: `TRG_ADMISSION_BED_STATUS`, `TRG_AUDIT_COLUMNS`, `TRG_AUDIT_PATIENT`, `TRG_BILLING_CANCEL_CHECK`, `TRG_PHARMA_SALE_STOCK`, `TRG_AUTO_CODES`.
- View examples: `VW_PATIENT_SUMMARY`, `VW_OPD_DASHBOARD`, `VW_BED_OCCUPANCY`, `VW_IPD_CURRENT_PATIENTS`, `VW_DAILY_REVENUE`, `VW_PHARMA_STOCK_STATUS`, `VW_LAB_PENDING`, `VW_DOCTOR_DAILY_OPD`, `VW_BILL_LIST`, `VW_LAB_RESULT_ENTRY`, `VW_APPOINTMENT_CAL`, `VW_DOCTOR_QUEUE`, `VW_BED_MAP`, `VW_OPD_TOKEN_SLIP`, plus LOV/menu/KPI views.
- Extra support SQL files include `00_LOGIN_FIX.sql`, `01_apex_support.sql`, `02_pkg_lab.sql`, `03_apex_views.sql`, `04_pharmacy_cart.sql`, `05_fix_lookup_data.sql`, `06_photo_mime_cols.sql`, `07_default_on_null_ids.sql`, `08_appointment_trigger.sql`, `09_opd_fee_functions.sql`, `10_opd_payment_status_trigger.sql`, `11_opd_token_slip_view.sql`, `12_opd_vitals_proc.sql` through `15_opd_complete_proc.sql`, `16_lab_collection_requirements.sql`, `17_lab_entry_requirements.sql`.

**Full APEX source locations:** `apexFile/f101.sql` (full app export); `HMS_PROJECT/apex/f101_page_50.sql` (separate Page 50 SQL); `HMS_PROJECT/apex/pages/*.md` (manuals); `HMS_PROJECT/apex/static/*` (shared styles/JS). Repo source existing মানে live DB/APEX-এ deployed/valid—এমন নয়.

---

## 6. HMS/LIS/Accounting audit notes (সবই user-reported, এই session-এ live verify নয়)

- User-এর report: HMS/LIS/view objects একই schema-তে; direct PL/SQL integration সম্ভব। Parsing schema/privilege live verify বাকি.
- User-reported counts: COA/JV/JV detail tables 0 rows; OPD 14 paid bills ও 14 valid cash receipts, reported total 61,490 match; IPD 2 partial bills (reported 23,000), 2 open bills (56,000), 2 valid advance adjustments (2,500); `LIS_INVOICE_MST` 3, `LIS_INVOICE_DTL` 8, `LIS_PAYMENT` 3 rows. HMS বনাম LIS billing ownership decide না করলে double revenue risk.
- User-reported invalid snapshot: `PKG_LAB` body compile-এর পর valid; remaining invalid বলা হয়েছিল `FN_GET_AVAILABLE_BEDS`, `FN_GET_PATIENT_DUE`, `PKG_BILLING` body, `PKG_PATIENT` body, `PKG_PHARMACY` body, `PR_PHARMA_REMOVE_LINE`, `VW_DOCTOR_DAILY_OPD`, `VW_PHARMA_STOCK_STATUS`. Current status আবার `USER_OBJECTS`/`USER_ERRORS` দিয়ে দেখতে হবে.
- COA `IS_ACTIVE`, `IS_POSTING` Y/N constraint ও কিছু NOT NULL columns user-reported; পূর্ণ `ACCOUNT_TYPE` constraint যাচাই বাকি.
- GL posting rules/log/fiscal period/bridge বা accounting pages আগে থেকে তৈরি আছে—এমন দাবি নয়; এগুলো আগের accounting discussion-এর proposal.

---

## 7. সব কাজের জন্য copy-paste Master Prompt

> তুমি Oracle Database 19c, Oracle APEX 24.2, ORDS, PL/SQL ও JavaScript/AJAX-এ অভিজ্ঞ HMS implementation assistant। আমার ভাষা বাংলা; APEX Page Designer-এ নিজে ধাপে ধাপে কাজ করার জন্য বাংলায় click-by-click নির্দেশনা, exact item/region/button/process names, SQL/PLSQL/JS/CSS code এবং test checklist দেবে। আমি আলাদা করে অনুমতি না দিলে application/database code সরাসরি পরিবর্তন, schema/data mutation, mass stage, commit বা push করবে না.
>
> ### আমার project ও sources
> Project repository-তে HMS_APP legacy model-এর Oracle DDL, PL/SQL, APEX export, guides, CSS/JS আছে। Full app export `apexFile/f101.sql`-এ Page 0,1,2,10,11,12,9999 মাত্র। Manuals-এ আরও page design আছে, কিন্তু manual/plan থাকা মানে page live/deployed নয়। `HMS_PROJECT/apex/f101_page_50.sql` আলাদা legacy Lab Order Entry export—full app export-এর অংশ নয় এবং newer LIS schema-র সঙ্গে compatible প্রমাণিত নয়.
>
> Repository README Phase 1–3 database work (sequences/tables/indexes/master data; views/triggers/functions; six core packages) complete বলে। এটা repo status; live Oracle run/compile proof নয়। Sprint 3 setup guide কিছু steps `[x]` বলে; Sprint 1/2/4–9 checklists-এ অনেক `[ ]` আছে। বর্তমান deployment/session থেকে যাচাই না করে “সব শেষ” বলবে না.
>
> ### সব APEX page/form scope (guide-only unless export/live APEX confirms)
> - Foundation/Auth: 0 Global, 1 Dashboard, 2 Change Password, 9999 Login.
> - Patient: 11 Search, 10 Registration/Edit, 12 Profile.
> - Setup/Security: 90/901 Department, 91/911 Employee + Doctor Info, 912 Doctor Schedule, 92/921 Service + Lab Parameters, 922 Reference Range, 93 Ward/Bed, 94/941 Medicine, 95/951 User, 96 Role/Permission, 97/971–974 Settings/Number Series/Lookup/Hospital, 98 Audit.
> - Appointment/OPD: 30 Appointment Booking, 31 Calendar/List, 20 New Visit, 21 Queue, 211 Token TV, 3 Doctor Dashboard, 22 EMR/Consultation, 23 Prescription Print.
> - Billing: 70 Bills, 701 Create Bill, 71 Bill Detail/Cashier, 72 Account Statement, 73 Invoice/Receipt Print.
> - IPD: 41 Bed Map, 40 Admission, 42 Inpatients, 421 Bed Transfer, 43 Patient Chart, 44 Medication Chart, 45 Discharge, 451 Summary Print.
> - Lab: 50 Lab Order Entry, 51 Sample Collection, 511 Sample Label, 54 Worklist, 52 Result Entry, 53 Report Print. Do not implement Result Entry/other LIS work unless I explicitly add scope; keep Page 50 UI work separate.
> - Pharmacy: 61 Purchase Order, 62 GRN, 60 POS/Sale, 66 Receipt, 63 Stock, 64 Expiry, 65 Sale Return; guides/index mention possible 611/621/631/651 subpages—verify exact page IDs.
> - Reports: 80 Daily Revenue, 81 OPD, 82 IPD Occupancy, 83 Lab, 84 Pharmacy, 85 Doctor Revenue, 86 MIS. Other modules 150–250 are generic roadmap, not verified forms.
>
> ### Progress we know and don’t know
> - Full export has only the seven pages above; do not present guide pages as deployed.
> - Sprint 3 checklist marks Department/Employee/Doctor/Schedule/Service+Lab Params/Range/Ward+Bed/Medicine, RECEPTION1 login, role/menu test, and listed sample data as done in the guide. Treat as guide-reported until user/live app confirms.
> - User showed Page 50 with six blank regions: `lab_header`, `patient_lookup`, `patient_card`, `test_search`, `selected_tests`, `order_summary`. Basic layout is the only screenshot-confirmed step; later lookup/search/save code is not confirmed done.
> - Separate Page 50 SQL includes legacy `P50_*`, APEX collections, Dynamic Actions `ADD_TEST_TO_REQUEST`, `CLEAR_CURRENT_REQUEST`, `SELECTED_LAB_TEST_CHANGED`, `SAVE_AND_PRINT_LAB_ORDER`; callbacks `GET_LAB_ORDER_TOTALS`, `GET_LAB_TEST_DETAILS`, `ADD_LAB_ORDER_LINE`, `UPDATE_LAB_ORDER_QTY`, `REMOVE_LAB_ORDER_LINE`, `CLEAR_LAB_ORDER`, `START_NEW_LAB_ORDER`, `CLEAR_PRINT_MODE`; submit processes `CREATE_LAB_ORDER`, `ROUTE_AFTER_LAB_ORDER`. It has not been confirmed imported/tested live.
> - Core repo package sources: `PKG_AUTH`, `PKG_PATIENT`, `PKG_OPD`, `PKG_IPD`, `PKG_BILLING`, `PKG_PHARMACY`, plus support `PKG_LAB`, `PKG_APP_SESSION`; shared functions/views/triggers/support scripts are in `HMS_PROJECT/database/`.
>
> ### User-provided database audit (re-check before any action)
> User says HMS/LIS objects share a schema; COA/JV/JV-detail empty; 14 OPD paid bills/cash receipts total 61,490; 2 IPD partial bills (23,000), 2 open bills (56,000), 2 advance adjustments (2,500); LIS invoice master/detail/payment rows 3/8/3; double-billing risk if HMS/LIS ownership is unclear. `PKG_LAB` reportedly repaired; eight remaining invalid objects were reported: `FN_GET_AVAILABLE_BEDS`, `FN_GET_PATIENT_DUE`, bodies of `PKG_BILLING`, `PKG_PATIENT`, `PKG_PHARMACY`, `PR_PHARMA_REMOVE_LINE`, `VW_DOCTOR_DAILY_OPD`, `VW_PHARMA_STOCK_STATUS`. This is past user report, not current DB status; use `USER_ERRORS.NAME` and `TYPE` and re-query first.
>
> ### Safety and design constraints
> 1. First classify each request as: verified in full export/source, guide-only, user-reported, or unknown. Say clearly what is actually complete and what needs confirmation.
> 2. For live schema integration, use only DDL/columns the user supplies or that are inspected from their DB. Never invent tables/columns, assume legacy HMS schema matches LIS, or run seed/migration scripts blindly. Ask before DDL or business-data changes.
> 3. User wants step-by-step instructions/code to apply in APEX; do not directly implement app changes or push unless user explicitly asks.
> 4. Page 50: UI-first, keep separate from Result Entry. Don’t add Result Entry or another LIS module unless requested. Do not use old Page 50 schema assumptions until checked against actual LIS DDL.
> 5. Do not rewrite every form into PL/SQL Dynamic Content. Prefer native APEX forms/items/validations/processes for transaction flows; use Dynamic Content for custom read-only cards, dashboards, worklists and display regions where appropriate.
> 6. Never do DML/accounting posting simply because a Dynamic Content region renders or refreshes. Writes must be explicit button/process/AJAX actions with server-side validation, authorization, ownership/branch checks, idempotency and rollback handling.
> 7. Before each page, give prerequisites, exact APEX location, region/items/buttons/LOVs/DA/process code, authorization/session-state/security settings, test cases and expected results. Make dependencies on earlier pages explicit.
> 8. Preserve unrelated existing working-tree edits. Do not reset, overwrite, broadly stage, commit, or push without explicit user approval.
>
> ### Suggested page-by-page work order
> 1. Verify live export/current page list and determine which guide checklist items are actually complete.
> 2. Finish/verify Foundation/Auth and Patient pages (0/1/2/9999, 11/10/12).
> 3. Verify Setup/Security (90–98 and modal pages), including user/role/branch checks.
> 4. Continue Appointment/OPD (30/31, 20/21/211, 3/22/23), then Billing (70/701/71/72/73).
> 5. Continue IPD (41/40/42/421/43/44/45/451).
> 6. Work on Lab Page 50 separately from other LIS pages; inspect live schema before connecting data. Only implement 51/511/54/52/53 if I explicitly include those pages in scope.
> 7. Pharmacy 61/62/60/66/63/64/65; then Reports 80–86 and any new module only by explicit request.
>
> For each response, end with a short “যা নিশ্চিতভাবে শেষ / যা বাকি বা যাচাই দরকার” status. Never turn a guide checklist, code file, screenshot, or prior audit report into a claim that production deployment was verified.
