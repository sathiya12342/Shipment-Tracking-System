-- FUNCTION: public.get_routing_details(character varying, character varying)

-- DROP FUNCTION IF EXISTS public.get_routing_details(character varying, character varying);

CREATE OR REPLACE FUNCTION public.get_routing_details(
	frmdt character varying,
	todt character varying)
    RETURNS TABLE(routeno character varying, portpair character varying, mrgno character varying) 
    LANGUAGE 'sql'
    COST 100
    VOLATILE PARALLEL UNSAFE
    ROWS 1000

AS $BODY$

 
 
select string_agg(rh.routing_master_no,',')as routing_master_no,case when (null_or_empty(rh.pot1)='f' 
and null_or_empty(rh.pot2)='f' and null_or_empty(rh.pot3)='f') then
concat(rh.pol_id,' , ',rh.pot1,' , ',rh.pot2, ' , ',rh.pot3, ' , ',rh.pod_id) 
when (null_or_empty(rh.pot1)='f' and null_or_empty(rh.pot2)='f' and null_or_empty(rh.pot3)='t') then 
concat(rh.pol_id,' , ',rh.pot1,' , ',rh.pot2, ' , ',rh.pod_id) 
when (null_or_empty(rh.pot1)='f' and null_or_empty(rh.pot2)='t' and null_or_empty(rh.pot3)='t') then 
concat(rh.pol_id,' , ',rh.pot1,' , ',rh.pod_id) else concat(rh.pol_id,' , ',rh.pod_id) end as portPair,
string_agg(mrg_no,',') mrgno from routing_master_hdr rh
left join mrg_v2_hdr mh on  mh.pol_id =rh.pol_id and mh.pod_id =rh.pod_id 
and mh.pot_id=rh.pot1 and mh.pot2_id=rh.pot2 and mh.pot3_id=rh.pot3
where null_or_empty(frmdt) or rh.created_date::date>=to_date(frmdt,'dd/mm/yyyy')
and null_or_empty(todt) or rh.created_date::date<=to_date(todt,'dd/mm/yyyy')
group by rh.pol_id,rh.pod_id,rh.pot1,rh.pot2,rh.pot3;

 
$BODY$;

ALTER FUNCTION public.get_routing_details(character varying, character varying)
    OWNER TO postgres;
select * from password_log pl where user_id='SCL0001'