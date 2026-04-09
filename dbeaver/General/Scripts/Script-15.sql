Detention Waiver Approve
select * from form_master_new fmn where form_code='F6471'"Detention Waiver Approve"


SELECT fp.form_code, fp.property_code, urn.user_rights_id 
FROM user_rights_new urn
JOIN form_property fp ON fp.form_property_id = urn.form_property_id
JOIN company_user cu ON cu.company_user_id = urn.company_user_id
WHERE  fp.form_code = 'F6471';

SELECT DISTINCT um.user_id, um.user_name,fp.property_code 
FROM user_master um
JOIN company_user cu ON cu.user_id = um.user_id
JOIN user_rights_new urn ON urn.company_user_id = cu.company_user_id
JOIN form_property fp ON fp.form_property_id = urn.form_property_id
WHERE fp.form_code = 'F6471' 
AND fp.property_code = 'M';

SELECT DISTINCT um.user_id, um.user_name, fp.property_code 
FROM user_master um
JOIN company_user cu ON cu.user_id = um.user_id
JOIN user_rights_new urn ON urn.company_user_id = cu.company_user_id
JOIN form_property fp ON fp.form_property_id = urn.form_property_id
WHERE fp.form_code = 'F6471' 
AND fp.property_code = 'AU';  -- 'M' ku badhula 'AU' potu paarunga