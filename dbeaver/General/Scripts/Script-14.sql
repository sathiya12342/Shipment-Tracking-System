select * from user_master where company_code = ? and user_id = ?

SELECT FORM_CODE,FORM_NAME,   DISPLAY_ORDER,
			 IMAGE_ICON_URL,   MODULE_CODE,  FORM_CODE_PARENT,  FORM_URL,
			  IS_PARENT FROM FORM_MASTER_NEW --where MODULE_CODE IN (?) and FORM_CODE 
			 (SELECT distinct FORM_CODE_PARENT
			  FROM FORM_MASTER_NEW fm inner join FORM_PROPERTY fp on fm.FORM_CODE=fp.FORM_CODE
			  inner join USER_RIGHTS_NEW ur on ur.FORM_PROPERTY_ID=fp.FORM_PROPERTY_ID
			  inner join company_user cu on cu.company_user_id=ur.company_user_id where cu.is_primary=1) and IS_ACTIVE='Y' ORDER BY DISPLAY_ORDER asc 

SELECT fp.form_code, fp.property_code, urn.user_rights_id 
FROM user_rights_new urn
JOIN form_property fp ON fp.form_property_id = urn.form_property_id
JOIN company_user cu ON cu.company_user_id = urn.company_user_id
WHERE  fp.form_code = 'F_DETENTION_APPROVE';