select  invoice_no,to_char(created_dt,'dd/mm/yyyy') createdon,quotation_no as blno,coalesce(consigname,cust_name) invoiceParty ,gh.currency,gd.tc_amount,description  from generalinvoice_dtl gd
join generalinvoice_hdr gh using (invoice_no)
left join vw_consignee on consigneecode=gh.customer
left join customer_master cm on cm.cust_code=gh.customer
where gd.particulars ='SC0726' and null_or_empty(quotation_no)='f' order by created_dt