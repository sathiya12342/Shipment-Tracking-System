select * from password_log pl where user_id='SFS0001'

select  h.claims_code as claimCode, h.claims_blno as blNo, 
    h.pol as pol,h.pod as pod, ct.ct_name as claimType, 
    to_char(h.incident_date, 'dd/MM/yyyy') as incidentDate, ls.legal_name as legalStage 
from legal_claims_hdr h left join legal_claims_dtl d  on h.claims_code::text = d.claims_code 
left join legal_stage ls on ls.legal_code::text = d.legal_stage
left join claim_type ct  on ct.ct_id::text = h.claim_type order by h.created_date desc;