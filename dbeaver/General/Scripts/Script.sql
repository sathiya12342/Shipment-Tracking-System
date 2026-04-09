-- FUNCTION: public.get_feeder_code_new(character varying, character varying, character varying)

-- DROP FUNCTION IF EXISTS public.get_feeder_code_new(character varying, character varying, character varying);

CREATE OR REPLACE FUNCTION public.get_feeder_code_new(
	'AEAJM' character varying,
	'DJJIB' character varying,
	'06/03/2026' character varying)
    RETURNS TABLE(opcode character varying, operator character varying, service character varying, feederid character varying) 
    LANGUAGE 'sql'
    COST 100
    VOLATILE PARALLEL UNSAFE
    ROWS 1000

AS $BODY$

	SELECT opCode, operator, service,feederid
	FROM (
		SELECT 
		distinct dtl.slot_purchase AS opCode, dtl.id as feederid,
			vm.vendor_shrt_name AS operator, 
			hdr.service_slot AS service,
			MAX(dtl.slot_purchase) OVER (
				PARTITION BY vm.vendor_shrt_name, hdr.service_slot
			) AS max_opCode
		FROM slot_purchase_dtl dtl
		INNER JOIN slot_purchase_hdr hdr 
			ON hdr.slot_purchase = dtl.slot_purchase
		LEFT JOIN vendor_master vm 
			ON vm.vendor_code = hdr.feeder_operator
		WHERE dtl.pol = 'AEAJM'
		  AND dtl.pod = 'DJJIB'
		  and hdr.from_date <= to_date('06/03/2026','dd/mm/yyyy') and hdr.to_date >=to_date('06/03/2026','dd/mm/yyyy')
		  --AND  to_date('06/03/2026','dd/mm/yyyy') between hdr.from_date and hdr.to_date--and hdr.from_date <= '06/03/2026'::date
	) t
	WHERE opCode = max_opCode;

$BODY$;

ALTER FUNCTION public.get_feeder_code_new(character varying, character varying, character varying)
    OWNER TO postgres;


select  * from slot_purchase_dtl where slot_purchase='FR004404'
