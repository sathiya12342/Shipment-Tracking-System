select * from v
vd  vp where vp.voyage_id='3FCT8-26020'
tb_vessels tv where tv.vesselcode='3FCT8'
portname, * from port_master pm where portcode='CMBTSAG'
voyage v 
tb_onboard_details tod 
tb_onboard b  tod  to2 
form_master_new fmn where form_name='Feeder Support Matrix' order by fmn.created_date desc  where form_name=''

select to_char(tod.onboard_status_date,'DD-MM-YYYY' ) as etd ,vm.vendor_name as operator ,tv.vesselname as vessel ,
			to2.voyage_id  as voyage,tod.container_no as cn ,tod.bl_no as bl,tod.container_type as ct,pm.portname as pol,pm2.portname  as pod
			from tb_onboard_details tod left join tb_onboard to2 on tod.onboard_id =to2.onboard_id
			left join vendor_master vm on tod.slot_operator =vm.vendor_code 
			left join port_master pm2 on pm2.portcode =tod.pod
			left join port_master pm on pm.portcode =to2.pol
			left join tb_vessels tv on tv.vesselcode =to2.vessel_id
			where extract(year from tod.onboard_status_date) = '2025'
			and tod.onboard_status_date is not null
			order by tod.onboard_status_date desc
			
			select * from vendor_master where vendor_name='AEGON SHIPPING INDIA PRIVATE LIMITED'--V0824
			
			select distinct sum(),slot_operator,  * from tb_onboard_details where extract(year from onboard_status_date) = '2025' --and slot_operator='V0824'
			and extract(month from onboard_status_date)='5'
			
			
			

SELECT 
        to_char(tod.onboard_status_date, 'DD-MM-YYYY') as etd,
        vm.vendor_name as operator,
       to2.vessel_id  as vessel, -- column name check pannikonga
        to2.voyage_id  as voyage,         -- column name check pannikonga
        tod.container_no as container_no,
        tod.bl_no as bl_no,
        tod.container_type as container_type,
       to2.pol  as pol,
        tod.pod as pod
    FROM tb_onboard_details tod
    JOIN vendor_master vm ON tod.slot_operator = vm.vendor_code
    left join tb_onboard to2 on tod.onboard_id =to2.onboard_id
  --  WHERE extract(year from tod.onboard_status_date) = 'p_year'
    AND tod.onboard_status_date IS NOT NULL
    ORDER BY tod.onboard_status_date;