options obs=100; /* cap input rows for the captured run */

/* the script's date range comes from commented-out %let lines; set them here */
%let date_min=01dec2021;
%let date_max=31dec2021;

/* stand-in for the warehouse library the script reads (d_dw) */
libname d_dw ".";

data d_dw.rorm_all;
  input line_item_id vendor_id customer_id orders revenue margin transaction_date :date9.;
  format transaction_date date9.;
  datalines;
1 100 900 1 250.00 60.00 02DEC2021
2 100 900 1 120.50 30.25 06DEC2021
3 100 901 1 80.00 12.00 09DEC2021
4 200 901 1 410.00 95.00 14DEC2021
5 200 902 1 75.00 15.00 15DEC2021
6 300 902 1 33.00 5.00 20DEC2021
7 300 900 0 19.00 2.00 21DEC2021
8 0 900 1 10.00 1.00 22DEC2021
;
run;

data d_dw.vendors;
  length company_name relationship_manager $20;
  input company_id company_name $ relationship_manager_id relationship_manager $;
  datalines;
100 Acme_Medical 11 Dana_Reyes
200 Birch_Supply 12 Sam_Okoye
300 Cobalt_Parts 11 Dana_Reyes
;
run;

data d_dw.line_item_details;
  length line_item_description $30;
  input line_item_id line_item_description $ contract_pro_id smart_order_conf smart_order_po smart_price_presented;
  datalines;
1 Probe_Cover . 1 1 1
2 Probe_Cover . 1 0 1
3 Cable_Assy . 0 0 0
4 Battery_Pack . 1 1 1
5 Battery_Pack . 1 1 0
6 Filter_Kit . 0 1 0
7 Filter_Kit . 0 0 0
8 Cuff_Large 77 1 1 1
;
run;

data d_dw.shipping_info;
  length shipping_method $12;
  input line_item_id shipping_method $;
  datalines;
1 GROUND
2 NEXT_DAY
3 GROUND
4 SECOND_DAY
5 GROUND
6 NEXT_DAY
7 GROUND
;
run;

data d_dw.tracking_numbers;
  input line_item_id shipment_leg_id;
  datalines;
1 1
2 1
4 1
5 1
6 1
;
run;

data d_dw.customers;
  length company_name lvl1_company_name $24;
  input company_id company_name $ lvl1_company_id lvl1_company_name $;
  datalines;
900 Northside_Clinic 9000 Northside_Health
901 Eastside_Clinic 9000 Northside_Health
902 Harbor_Hospital 9100 Harbor_Group
;
run;
