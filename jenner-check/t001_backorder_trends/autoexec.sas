options obs=100; /* cap input rows for the captured run */

/* the script's date range comes from commented-out %let lines; set them here */
%let start_date=01dec2021;
%let end_date=28feb2022;

/* stand-in for the warehouse library the script reads (d_dw) */
libname d_dw ".";

data d_dw.rorm_all;
  input line_item_id vendor_id requests;
  datalines;
1 100 1
2 100 1
3 100 1
4 200 1
5 200 1
6 300 1
7 300 1
8 100 1
;
run;

data d_dw.line_item_details;
  length line_item_description $30 replacement_part_number_stripped requested_part_number_stripped $12;
  input line_item_id ever_backordered line_item_status_id line_item_description $ replacement_part_number_stripped $ requested_part_number_stripped $;
  datalines;
1 1 1 Probe_Cover PN100 PN100
2 0 1 Probe_Cover PN100 PN100
3 1 2 Cable_Assy . PN200
4 0 1 Battery_Pack PN300 PN300
5 1 1 Battery_Pack PN300 PN300
6 0 5 Filter_Kit PN400 PN400
7 0 1 Filter_Kit . PN400
8 1 1 Cuff_Large PN500 PN500
;
run;

data d_dw.line_item_status_summary;
  input line_item_id first_ordered_timestamp :datetime20.;
  format first_ordered_timestamp datetime20.;
  datalines;
1 05DEC2021:09:15:00
2 18DEC2021:13:40:00
3 03JAN2022:10:05:00
4 20JAN2022:16:22:00
5 02FEB2022:08:30:00
6 10FEB2022:11:11:00
7 15FEB2022:14:50:00
8 25DEC2021:12:00:00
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

data d_dw.calendar;
  input date_key :datetime20. month_end :datetime20.;
  format date_key month_end datetime20.;
  datalines;
05DEC2021:00:00:00 31DEC2021:00:00:00
18DEC2021:00:00:00 31DEC2021:00:00:00
25DEC2021:00:00:00 31DEC2021:00:00:00
03JAN2022:00:00:00 31JAN2022:00:00:00
20JAN2022:00:00:00 31JAN2022:00:00:00
02FEB2022:00:00:00 28FEB2022:00:00:00
10FEB2022:00:00:00 28FEB2022:00:00:00
15FEB2022:00:00:00 28FEB2022:00:00:00
;
run;
