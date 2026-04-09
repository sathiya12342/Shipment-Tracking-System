select tod.bl_no as blNo, tod.booking_no as bookingNo, cm.cust_name as customerName, 
         string_agg(tod.container_no, ', ') as containerNumber, to2.vessel_id as vessel, to2.voyage_id as voyage, tod.pod as pot, 
         case coalesce(nullif(b.booking_type2, ''), b.bookingtype) 
             when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' 
             when '4' then 'Cross Trade T/S SCL' when '5' then 'Nomination T/S SCL' 
             when '6' then 'Cross Trade Direct' when '7' then 'Nomination Direct' 
             else '' end as bookingTypeView 
         from tb_onboard to2 
         join tb_onboard_details tod on to2.onboard_id = tod.onboard_id 
         join booking b on b.booking_no = tod.booking_no 
         left join customer_master cm on cm.cust_code = b.customer 
         --where to2.vessel_id = ? and to2.voyage_id = ? and tod.pod = ? 
         and (select s.cms_codes_id from t_container_status s where s.container_id = tod.cont_id order by s.container_status_id desc limit 1) in ('LDF', 'LTF') 
         and not exists (select 1 from rob_assign_dtl rad where rad.booking_no = tod.booking_no and rad.container_no = tod.container_no) 
         group by tod.bl_no, tod.booking_no, cm.cust_name, to2.vessel_id, to2.voyage_id, tod.pod, b.booking_type2, b.bookingtype 
         order by tod.booking_no