select id as lateblid,bl_no as blNo,pol_id as polcode,pod_id as podcode,um.user_name as createdby,to_char(cwh.created_at,'dd/mm/yyyy') as createddt,
											um2.user_name as apprevedby,to_char(cwh.approved_dt,'dd/mm/yyyy')as approveddt,cwh.status as status,um3.user_name as rejectedby,to_char(cwh.rejected_at,'dd/mm/yyyy') as rejecteddt
											from charge_waiver_hdr cwh
											left join user_master um2 on um2.user_id=cwh.approved_by
							                left join user_master um3 on um3.user_id=cwh.rejected_by
											left join user_master um on um.user_id = cwh.created_by order by id desc
select cwh.bl_no as blNo,pol_id as polcode,pod_id as fpod,charge_code as chargeCode,charge_loc as chargelocation,
	         d20_rate as d20rate,d40_rate as d40rate,r40_rate as r40rate,special_rate as specialrate,
	         prepaid_freight as prepaidfre,ecrs_prepaid_freight as ecrsprepaidfre,local_prepaid as localpre,ecrs_local_prepaid as ecrslocalpre,
	         postpaid_freight as postpaidfre,ecrs_postpaid_freight as ecrspostfre,local_postpaid as localpost,ecrs_local_postpaid as ecrslocalpostpaid,cwh.id as lateblid,
	         pm.portname as polName,pm2.portname as podName,concat(charge_code,'-',sm.sur_name) as chargecodename,case when charge_loc='1' then 'Freight Prepaid' 
	         when charge_loc='2' then 'Origin Prepaid' when charge_loc='3' then 'Destination Prepaid' when charge_loc='4' then 'Freight Collect' when charge_loc='5' then 'Origin Collect' when
	         charge_loc='6' then 'Destination Collect' 
	         end as chargelocname,d20_rate as d20rate,d40_rate as d40rate,r40_rate as r40rate,special_rate as specialrate,case when prepaid_freight='0' then 'Generated' else 'Not Generated' end 
	         as prepaidfrename,case when ecrs_prepaid_freight='0' then 'Included' else 'Not Included' end  as ecrsprepaidfrename,case when local_prepaid='0' then 'Generated' else 'Not Generated' end 
	         as localprename,case when ecrs_local_prepaid='0' then 'Included' else 'Not Included' end  as ecrslocalprename,case when postpaid_freight='0' then 'Generated' else 'Not Generated' end  as postpaidfrename,
	         case when ecrs_postpaid_freight='0' then 'Included' else 'Not Included' end  as ecrspostfrename,case when local_postpaid='0' then 'Generated' else 'Not Generated' end as localpostname,
	         case when ecrs_local_postpaid='0' then 'Included' else 'Not Included' end as ecrslocalpostpaidname,approve_d20rate as appd20rate,approve_d40rate as appd40rate,approve_r40rate as appr40rate,
	         approve_specialrate as appspecialrate,approved_remarks as remarks,req_d20_rate as reqd20rate, req_d40_rate as reqd40rate,req_r40_rate as reqr40rate,req_special_rate as reqspecialrate,to_char(cwh.discharge_dt,'dd/mm/yyyy') as dischargedt,to_char(cwh.atd_dt,'dd/mm/yyyy') as atddate,to_char(cwh.discharge_dt,'dd/mm/yyyy') as dischargedateview,to_char(cwh.atd_dt,'dd/mm/yyyy') as atddateview, 
	         cwh.cw_inv_no as cw_inv_no, cwh.cw_cn_no as cw_cn_no, 
	         to_char(gih.invoice_dt, 'dd/mm/yyyy') as invoiceDate, 
	         to_char(cnh.creditnote_date, 'dd/mm/yyyy') as voucherDate 
	         from charge_waiver_hdr cwh
	         left join port_master pm on pm.portcode=pol_id
	         left join port_master pm2 on pm2.portcode=pod_id
	         left join surcharge_master sm on sm.sur_code=charge_code
	         left join user_master um on um.user_id = cwh.created_by
	         left join generalinvoice_hdr gih on gih.invoice_no = cwh.cw_inv_no
	         left join creditnote_temp_hdr cnh on cnh.creditnote_no = cwh.cw_cn_no
	         
	         select * from charge_waiver_hdr cwh 
	         
	         select id as lateblid,bl_no as blNo,pol_id as polcode,pod_id as podcode,um.user_name as createdby,to_char(cwh.created_at,'dd/mm/yyyy') as createddt,d20_rate as d20rate,
	         approve_d20rate as appd20rate,req_d20_rate as reqd20rate,d40_rate as d40rate,req_d40_rate as reqd40rate,approve_d40rate as appd40rate,r40_rate as r40rate,req_r40_rate as reqr40rate,
	         approve_r40rate as appr40rate,special_rate as specialrate,approve_specialrate as appspecialrate,req_special_rate as reqspecialrate,
	         cwh.cw_inv_no as cw_inv_no, to_char(gih.invoice_dt, 'dd/mm/yyyy') as invoiceDate, cwh.cw_cn_no as cw_cn_no, 
	         to_char(cnh.creditnote_date, 'dd/mm/yyyy') as voucherDate ,cwh.status as status
	         from charge_waiver_hdr cwh
	         left join user_master um on um.user_id = cwh.created_by
	         left join generalinvoice_hdr gih on gih.invoice_no = cwh.cw_inv_no
	         left join creditnote_temp_hdr cnh on cnh.creditnote_no = cwh.cw_cn_no order by created_at desc
	         
	         
											left join user_master um2 on um2.user_id=cwh.approved_by
							                left join user_master um3 on um3.user_id=cwh.rejected_by
											 order by id desc
