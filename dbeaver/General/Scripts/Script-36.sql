public static final String get_rob_pending_containers = with target_containers as ( 
             select tod.cont_id, tod.container_no, tod.booking_no, tod.bl_no, tod.pod, to2.vessel_id, to2.voyage_id 
             from tb_onboard to2 
             join tb_onboard_details tod on to2.onboard_id = tod.onboard_id 
             where to2.vessel_id = '' and to2.voyage_id = '' and tod.pod = ''
         ), 
         latest_ldf_status as ( 
             select distinct on (tcs.container_id) tcs.container_id, tcs.cms_codes_id 
             from t_container_status tcs 
             where tcs.container_id in (select cont_id from target_containers)  // Fast Lookup: Only check relevant boxes
             order by tcs.container_id, tcs.container_status_id desc 
         ) 
         select tc.bl_no as blNo, tc.booking_no as bookingNo, cm.cust_name as customerName, 
         string_agg(tc.container_no, ', ') as containerNumber, tc.vessel_id as vessel, tc.voyage_id as voyage, tc.pod as pot, 
         case coalesce(nullif(b.booking_type2, ''), b.bookingtype) 
             when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' 
             when '4' then 'Cross Trade T/S SCL' when '5' then 'Nomination T/S SCL' 
             when '6' then 'Cross Trade Direct' when '7' then 'Nomination Direct' 
             else '' end as bookingTypeView 
         from target_containers tc 
         join latest_ldf_status lls on lls.container_id = tc.cont_id 
         join booking b on b.booking_no = tc.booking_no 
         left join customer_master cm on cm.cust_code = b.customer 
         where lls.cms_codes_id in ('LDF', 'LTF') 
         and not exists (select 1 from rob_assign_dtl rad where rad.booking_no = tc.booking_no and rad.container_no = tc.container_no) 
         group by tc.bl_no, tc.booking_no, cm.cust_name, tc.vessel_id, tc.voyage_id, tc.pod, b.booking_type2, b.bookingtype 
         order by tc.booking_no