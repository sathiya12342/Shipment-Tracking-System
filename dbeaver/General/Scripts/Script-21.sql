select * from fn_get_legal_claim_voyage_dropdown('SFS25SOKJEA002208', 'ASLB')


select * from outward_bls ob limit 1
select claims_code as claimCode, claims_blno as blNo, pod as pod from legal_claims_hdr order by created_date desc
	select * from  legal_claims_hdr
	
	ALTER TABLE legal_claims_hdr
ADD COLUMN ex_rate numeric;

ALTER TABLE legal_claims_condtl
ADD COLUMN current_status varchar(50);