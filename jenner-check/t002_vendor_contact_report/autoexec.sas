options obs=100; /* cap input rows for the captured run */
options validvarname=any; /* the script uses name literals such as "Contact ID"n */

/* stand-in for the warehouse library the script reads (d_dw) */
libname d_dw ".";

data d_dw.company_requestors;
  length first_name last_name position_description main_phone email_address salesrep_user_name company_name $24
         fax_line direct_line website cell_phone alt_phone alt_fax pager emergency_phone $16
         active cc_active vendor_ind $1;
  input requestor_id company_id company_name $ first_name $ last_name $ position_description $ main_phone $ email_address $
        salesrep_user_name $ active $ cc_active $ vendor_ind $;
  datalines;
1 100 Acme_Medical Maria Lopez Sales_Mgr 555-0101 mlopez@acme.example jsmith Y Y Y
2 100 Acme_Medical Tom Hill Buyer 555-0102 thill@acme.example jsmith Y Y Y
3 200 Birch_Supply Anika Rao Owner 555-0201 arao@birch.example kwong Y Y Y
4 300 Cobalt_Parts Lee Chen Rep 555-0301 lchen@cobalt.example kwong N Y Y
5 400 Delta_Hosp Pat Moore Buyer 555-0401 pmoore@delta.example jsmith Y Y N
;
run;

data d_dw.vendors;
  length relationship_manager $20 smart_order_enabled smart_label_enabled $1;
  input company_id relationship_manager_id relationship_manager $ smart_order_enabled $ smart_label_enabled $;
  datalines;
100 11 Dana_Reyes Y N
200 12 Sam_Okoye N N
300 11 Dana_Reyes Y Y
;
run;

data d_dw.requestors;
  length requestor_name $24;
  input requestor_id requestor_name $;
  datalines;
1 Maria_Lopez
2 Tom_Hill
3 Anika_Rao
4 Lee_Chen
5 Pat_Moore
;
run;

data d_dw.vendor_auto_order;
  length settings $12;
  input vendor_id ship_priority_id settings $;
  datalines;
100 1 EMAIL
100 2 EMAIL
100 3 FAX
200 1 PORTAL
200 4 EMAIL
300 5 EMAIL
;
run;
