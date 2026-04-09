select tcs.cms_codes_id,tcs.container_id,* from container c 
join t_container_status tcs on c.container_id =tcs.container_id
where c.container_number ='CRXU3444558'
 tcs.f
 
 select * from container_status cs  order by created_dt desc limit 10
 
 select * from t_container_status tcs order by status_date desc limit 10

 select * from rob_assign_hdr rah  
 
 insert into t_container_status (container_id, cms_codes_id, status_date, vessel_id, voyage_id, depot_id, pol_id, pod_id,
 	booking_no, bl_no, created_by, created_date, form_code) 
    select c.container_id, 'RDF', now(), h.vessel, h.voyage, h.pot, h.ex_pot, h.pot, d.booking_no, d.bl_no, ?, now(), 'F65683' 
    from rob_assign_dtl d join rob_assign_hdr h on h.rob_id = d.rob_id 
    join container c on c.container_number = d.container_no 
    where h.rob_id = ?
    
    update rob_assign_hdr set approval_status ='Pending' where rob_id ='4' ?
    
    select rob_id as robId, ex_vessel as exVessel, ex_voyage as exVoyage, ex_pot as exPot, 
             vessel, voyage, pot, next_terminal as nextTerminal, to_char(etd_pot,'dd/mm/yyyy hh24:mi') as etdPot, 
             to_char(eta_next_port,'dd/mm/yyyy hh24:mi') as etaNextPort ,
            um.user_name as approvedBy, to_char(h.approved_date, 'dd/mm/yyyy hh24:mi') as approvedDate, h.approval_status as approvalStatus
             from rob_assign_hdr h left join user_master um on um.user_id = h.approved_by