create or replace function public.get_container_wise_details(p_year numeric,p_operator character varying)
	RETURNS TABLE(etd character varying, operatorName character varying, vessel character varying, voyage character varying, conNo character varying, blNo character varying, conType character varying, pol character varying, pod character varying) 
    LANGUAGE 'sql'
    COST 100
    VOLATILE PARALLEL UNSAFE
    ROWS 1000
    
AS $BODY$

	select to_char(tod.onboard_status_date,'DD-MM-YYYY' ) as etd ,vm.vendor_name as operatorName ,tv.vesselname as vessel ,
			to2.voyage_id  as voyage,tod.container_no as conNo ,tod.bl_no as blNo,tod.container_type as conType,pm.portname as pol,pm2.portname  as pod
			from tb_onboard_details tod left join tb_onboard to2 on tod.onboard_id =to2.onboard_id
			left join vendor_master vm on tod.slot_operator =vm.vendor_code 
			left join port_master pm2 on pm2.portcode =tod.pod
			left join port_master pm on pm.portcode =to2.pol
			left join tb_vessels tv on tv.vesselcode =to2.vessel_id
			where extract(year from tod.onboard_status_date) = p_year
			and vm.vendor_name=p_operator
			and tod.onboard_status_date is not null
			order by tod.onboard_status_date desc

	
$BODY$;
