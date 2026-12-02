options obs=100; /* cap input rows for the captured run */

/* the script's date range comes from commented-out %let lines; set them here */
%let date_min=08aug2021;
%let date_max=02feb2022;

/* stand-in for the warehouse library the script reads (d_dw) */
libname d_dw ".";

data d_dw.returns_all;
  input line_item_id rga_number rga_type_id active $ created_timestamp :date9.;
  format created_timestamp date9.;
  datalines;
1 5001 2 Y 01SEP2021
1 5002 4 Y 15SEP2021
2 5003 2 Y 20OCT2021
3 5004 3 Y 02NOV2021
4 5005 4 N 03DEC2021
4 5006 4 Y 05JAN2022
;
run;

data d_dw.line_item_details;
  input line_item_id pim_item_number :$12. vendor_id price_rule_id;
  datalines;
1 V100-AAA 100 7
2 V100-BBB 100 8
3 V200-CCC 200 7
4 V300-DDD 300 9
;
run;

data d_dw.pim_items;
  length item_number $12 description $30;
  input item_number $ company_id description $;
  datalines;
V100-AAA 100 Probe_Cover
V100-BBB 100 Cable_Assy
V200-CCC 200 Battery_Pack
V300-DDD 300 Filter_Kit
;
run;

data d_dw.vendors;
  length company_name $20;
  input company_id company_name $;
  datalines;
100 Acme_Medical
200 Birch_Supply
300 Cobalt_Parts
;
run;

data d_dw.raven_formulary_ostring_usage;
  length o_string $12;
  input document_id o_string $;
  datalines;
1 V100-AAA
2 V100-AAA
3 V200-CCC
4 V300-DDD
;
run;

data d_dw.pim_item_prices;
  length oem_item_number $12;
  input oem_item_number $;
  datalines;
V100-AAA
V100-BBB
V200-CCC
V300-DDD
;
run;

data d_dw.apollo_add_to_list;
  length list_name $16;
  input ps_number list_name $;
  datalines;
11 Spring_Promo
12 Core_List
13 Core_List
;
run;

data d_dw.apollo_add_to_list_item;
  length pim_item_number $12;
  input pspn pim_item_number $;
  datalines;
11 V100-AAA
12 V100-AAA
12 V200-CCC
13 V300-DDD
;
run;

data d_dw.pricing_rules;
  input price_rule_id prod_seg_part_number;
  datalines;
7 1
8 .
9 2
;
run;
