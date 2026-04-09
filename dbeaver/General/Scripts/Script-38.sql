with t as (select admin_no as adminNo,vm.vendor_name as vendorName,to_char(h.invoice_date,'dd/MM/yyyy') as invoiceDate,h.invoice_no as invoiceNo,h.tc_amount as tcAmount, 
			  pih.invoice_no as purchaseNo,concat(um.user_name,'-',to_char(h.created_date,'dd/MM/yyyy')) as createdBy, 
			  concat(um1.user_name,'-',to_char(h.level_one_approved_date,'dd/MM/yyyy')) as approvedBy, 
			  concat(um2.user_name,'-',to_char(h.level_two_approved_date,'dd/MM/yyyy')) as approvedBy1, 
			  coalesce(level_one_approved_status,'') as approvedStatus,coalesce(level_two_approved_status,'') as approvedStatus1, 
			  case when level_one_approved_status in ('Approved','Rejected') then false else true end as leveloneflag, 
			  case when level_two_approved_status in ('Approved','Rejected') then false else true end as leveltwoflag,
			  to_char(pih.invoice_dt,'dd/MM/yyyy') as purchaseDt,string_agg(payment_voucher_no, ',') voucherNo,
			  string_agg(to_char(cr.voucher_dt,'dd/MM/yyyy'), ',') as voucherDt 
			  from  admin_bill_passing_hdr h 
			  left join vendor_master vm on  acct_head_code = supplier_code 
			  left join PURCHASE_INVOICE_HDR_TEMP piht  on piht.slot_purchase_no = admin_no 
			  left join PURCHASE_INVOICE_HDR pih  on pih.purchase_inv_temp=piht.invoice_no  
			  left join user_master um on user_id = h.created_by 
			  left join user_master um1 on um1.user_id = h.level_one_approved_by 
			  left join user_master um2 on um2.user_id = h.level_two_approved_by 
			  left join cb_payment_invoice_dtl on invoice=pih.invoice_no 
			 	left join cashbank_pay_hdr cr on voucher_no=payment_voucher_no
			  group by admin_no,vm.vendor_name,h.invoice_date,h.invoice_no,h.tc_amount,pih.invoice_no,um.user_name,h.created_date,
			  um1.user_name, h.level_one_approved_date,um2.user_name,h.level_two_approved_date,level_one_approved_status,level_two_approved_status,pih.invoice_dt 
			  order by h.created_date desc ) select * from t 