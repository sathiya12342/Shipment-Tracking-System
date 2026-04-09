select *  from company_document_attachment 
delete from company_document_register where DOCUMENT_ID ='CDR0003'
select DOCUMENT_ID as documentId,DOCUMENT_NAME as documentName,DOCUMENT_NUMBER as documentNumber,   
				ISSUE_DATE as issueDate,EXPIRY_DATE as expiryDate,STATUS as status,REMARKS as remarks,ISSUING_AUTHORITY as issuingAuthority ,document_type as docType from company_document_register
			  where DOCUMENT_ID =?

alter table Company_document_register add column document_type varchar(50)

create table company_document_attachment(attachment_id serial primary key, document_id varchar(50),
										 file_name varchar(255),file_path varchar(500),uploaded_by varchar(255),uploaded_date TIMESTAMP,
										constraint fk_company_doc_reg foreign key (document_id) references company_document_register(document_id) on delete cascade)




