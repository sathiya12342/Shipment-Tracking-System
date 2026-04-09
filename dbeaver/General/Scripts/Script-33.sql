select * from tb_onboard to2 where vessel_id='ITALUNIV'and voyage_id='ITALUNIV-183E' --and pol='LKJCT'

select * from tb_onboard_details tod where onboard_id='OB2600343'and tod.pod ='LKJCT'order by onboard_status_date desc 

select *  from outward_cntrs oc 

with LatestStatus as (  
			select distinct on (container_id) container_id, cms_codes_id  
			from t_container_status  
			order by container_id, container_status_id desc  
		) 
select  * from container c join LatestStatus ls on ls.container_id = c.container_id  

select * from container  c 
select *,case COALESCE(NULLIF(booking_type2, ''), b.bookingtype )  when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' 
when '4' then 'Cross Trade T/S SCL' when '5' then 'Nomination T/S SCL'  when '6' then 'Cross Trade Direct' 
when '7' then 'Nomination Direct'  when '8' then 'Cross Trade T/S Thru Slot' when '9' then 'Nomination T/S Thru Slot' else '' 
end bookingtypeview 
from  booking_routing br join booking b  on b.booking_no=br.booking_no 

with LatestStatus as (  
			select distinct on (container_id) container_id, cms_codes_id  
			from t_container_status  
			order by container_id, container_status_id desc  
		)  
		
select ls.cms_codes_id,to2.vessel_id,to2.voyage_id,tod.pod,cm.cust_name,tod.booking_no,tod.bl_no,tod.container_no,case COALESCE(NULLIF(booking_type2, ''), b.bookingtype )  when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' 
when '4' then 'Cross Trade T/S SCL' when '5' then 'Nomination T/S SCL'  when '6' then 'Cross Trade Direct' 
when '7' then 'Nomination Direct'  when '8' then 'Cross Trade T/S Thru Slot' when '9' then 'Nomination T/S Thru Slot' else '' 
end bookingtypeview  from tb_onboard to2 join tb_onboard_details tod on to2.onboard_id= tod.onboard_id
join booking b on b.booking_no = tod.booking_no  
		join customer_master cm on cm.cust_code = b.customer  
		join outward_cntrs oc on oc.bl_no = tod.bl_no  
		join container c on c.container_id = oc.cntr_no  
		join LatestStatus ls on ls.container_id = c.container_id  
where to2.vessel_id = 'ITALUNIV' and to2.voyage_id = 'ITALUNIV-183E' and tod.pod = 'LKJCT'  and 
ls.cms_codes_id = 'LDF'  

where t.vesselid = 'ITALUNIV' and t.voyagerouting = 'ITALUNIV-183E' and t.fromport = 'LKJCT'  
		  and ls.cms_codes_id = 'LDF'  

	select* from  t_container_status tcs  join container c on c.container_id =tcs.container_id where cms_codes_id = 'LDF' and c.container_number ='MSCU7899281'
	order by  tcs.status_date desc limit 1
	
	select  to2.vessel_id as exVessel,to2.voyage_id as exVoyage,tod.pod as pod,
	tod.booking_no , string_agg(c.container_number, ', ') as containerNumber,tod.bl_no,cm.cust_name as customerName
	from tb_onboard to2 join tb_onboard_details tod on tod.onboard_id =to2.onboard_id
	join container c on c.container_number =tod.container_no
	join t_container_status tcs on tcs.container_id =c.container_id
	join booking b on b.booking_no = tod.booking_no 
	join customer_master cm on cm.cust_code = b.customer 
	where tcs.cms_codes_id = 'LDF' and c.container_number =tod.container_no
	group by to2.onboard_id ,tod.onboard_details_id,c.container_id,tcs.container_status_id,cm.cust_name
	
	
	
	
	select * from tb_onboard_details tod limit 10
	select * from t_container_status limit 10
	select * from tb_onboard limit 10
	select * from container limit 10
	
	
	
	select tod.bl_no as blNo, tod.booking_no as bookingNo, tod.container_no as containerNo, to2.vessel_id as vessel, to2.voyage_id as voyage,
	tod.pod, case COALESCE(NULLIF(booking_type2, ''), b.bookingtype )  when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' 
when '4' then 'Cross Trade T/S SCL' when '5' then 'Nomination T/S SCL'  when '6' then 'Cross Trade Direct' 
when '7' then 'Nomination Direct'  when '8' then 'Cross Trade T/S Thru Slot' when '9' then 'Nomination T/S Thru Slot' else '' 
end bookingtypeview,cm.cust_name as customerName,max(tcs.status_date) as statusdate
	from tb_onboard_details tod 
	join tb_onboard to2 using(onboard_id)
	join t_container_status tcs on tod.cont_id = tcs.container_id and tcs.booking_no=tod.booking_no and tcs.voyage_id=to2.voyage_id 
	left join booking_routing br on br.booking_no = tod.booking_no
	join booking b on b.booking_no =br.booking_no
	left join customer_master cm on cm.cust_code =b.customer
	where cms_codes_id in('LDF','LTF') 
	group by tod.bl_no,tod.booking_no,tod.container_no,to2.vessel_id,to2.voyage_id,tod.pod,b.booking_type2,b.bookingtype,
	cm.cust_name
	 
	
	select * from t_container_status tcs join tb_onboard_details tod on tod.cont_id = tcs.container_id  where  tcs.status_date   = (select max(tcs2.status_date )
       from t_container_status tcs2 where tcs2.container_id = tod.cont_id ) and tcs.cms_codes_id in ('LDF', 'LTF') order by tcs.status_date desc 
	
       
       
       
       
       
       
       
       
	
	select * from t_container_status tcs 
	join 	(SELECT container_id, MAX(container_status_id) AS max_id  FROM t_container_status group by container_id)lt
	on tcs.container_status_id =lt.max_id  where tcs.cms_codes_id in ('LDF','LTF')
	
	
	
	
	
	
	
	
	
	
	with latest as( SELECT  container_id, MAX(container_status_id) AS max_id  FROM t_container_status 	GROUP BY container_id ) 
	select tod.bl_no as blNo,tod.booking_no as bookingNo,cm.cust_name as customerName,string_agg(tod.container_no, ', ') as containerNumber,
    to2.vessel_id as vessel,to2.voyage_id as voyage,tod.pod as pot,case coalesce(nullif(b.booking_type2, ''), b.bookingtype)
        when '1' then 'Direct' when '2' then 'T/S thru Slot' when '3' then 'T/S SCL' when '4' then 'Cross Trade T/S SCL'
        when '5' then 'Nomination T/S SCL' when '6' then 'Cross Trade Direct' when '7' then 'Nomination Direct'
        else '' end as bookingTypeView
from tb_onboard to2 
join tb_onboard_details tod  on to2.onboard_id = tod.onboard_id
join booking b on b.booking_no = tod.booking_no 
left join customer_master cm on cm.cust_code = b.customer
join t_container_status tcs on tcs.container_id = tod.cont_id and tcs.booking_no =tod.booking_no and tcs.voyage_id =to2.voyage_id
join latest on  tcs.container_status_id = latest.max_id 
where to2.vessel_id = 'ZGQ' and to2.voyage_id = 'ZGQ-0005E' and tod.pod = 'LKJCT' and 
tcs.cms_codes_id in ('LDF','LTF')
group by 
    tod.bl_no, tod.booking_no, cm.cust_name, 
    to2.vessel_id, to2.voyage_id, tod.pod, 
    b.booking_type2, b.bookingtype
order by tod.booking_no
	





SELECT t.container_status_id  FROM t_container_status t
JOIN ( SELECT container_id, MAX(container_status_id) AS max_id FROM t_container_status  GROUP BY container_id ) latest
ON t.container_id = latest.container_id
AND t.container_status_id = latest.max_id
WHERE t.cms_codes_id in ('LDF', 'LTF') --and container_type_id='20GP'
LIMIT 10

