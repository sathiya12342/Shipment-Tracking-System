SFS/LEGAL/2026/00001

select * from legal_claims_hdr

select * from legal_claims_dtl
delete from legal_claims_dtl where claims_code='SFS/LEGAL/2026/00001'

delete from legal_claims_hdr where claims_code='SFS/LEGAL/2026/00001'

select * from legal_claims_condtl
delete from legal_claims_condtl where claims_code='SFS/LEGAL/2026/00001'