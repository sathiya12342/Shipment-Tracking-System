
alter table backdate_waiver add column status varchar(20) default 'Pending'; 
alter table backdate_waiver add column tc_amount varchar(50);
alter table backdate_waiver add column bc_amount varchar(50);
alter table backdate_waiver add column exchange_rate varchar(50);
alter table backdate_waiver add column currency varchar(10);
alter table backdate_waiver add column invoice_no varchar(50);
alter table backdate_waiver add column approved_by varchar(50);
alter table backdate_waiver add column approved_date timestamp;

alter table backdate_waiver add column waiver_no  varchar(20);
create sequence waiver_no_seq start 1;

alter table  backdate_waiver_files drop constraint if exists  backdate_waiver_files_waiver_id_fkey;

alter table  backdate_waiver_files add column waiver_no varchar(20);
alter table  backdate_waiver drop  constraint  backdate_waiver_pkey; 
alter table  backdate_waiver add primary key (waiver_no); 

alter table backdate_waiver_files add constraint waiver_no_fkey 
    foreign key (waiver_no) references backdate_waiver(waiver_no) on delete cascade;


select * from form_property fp where form_code='F65645'and property_code='M'
select * from backdate_waiver_files add column status

tc_amount bc_amount exchange_rate currency invoice_no approved_by approved_date

select * from backdate_waiver bw 

 select bdr.id as backDateId, um.user_name as requesterName,  
    	    bdr.agencylocation as agencylocationName, mm.module_name as modulesName,  
    	    fm.form_name as submodulesName,  
    	   	coalesce(nullif(bdr.penality, ''), '0')::numeric as oriPenalty ,
    	    gh.tc_amount as tcAmount,gh.bc_amount as bcAmount , gh.exchange_rate as exchangeRate , gh.currency as currency,gh.invoice_no as  invNo
    	    from backdate_access_request bdr  
    	    left join user_master um on um.user_id = bdr.requester  
    	    left join module_master mm on mm.module_code = bdr.modules  
    	    left join form_master_new fm on fm.form_code = bdr.submodules  
    	    left join generalinvoice_hdr gh  on gh.backdateid =bdr.id
    	    where bdr.id = ?

    	    
    	    select backdateid,invoice_no,*  from generalinvoice_hdr gh 

select * from backdate_access_request bar left join generalinvoice_hdr gh on gh.backdateid = bar.id  


insert into generalinvoice_hdr (invoice_no,invoice_dt,blrelated,invlocation,customer,invtype,currency,exchange_rate,subject,inv_quotation,bc_amount,tc_amount,MAIN_ACCOUNT_CODE,SUB_GROUP_CODE,gi_company_code,mode,created_by,created_dt,tues_20,tues_40,agentcode,backdateid,gi_invoice_type_flag) values (?,to_date(?,'dd/mm/yyyy'),'N',?,?,'Export',?,?,'Backed Dated User Right Penalty','NIL',?,?,?,?,'C0001','M',?,now(),0,0,?,?,?)

insert into GeneralInvoice_dtl (INVOICE_NO,SL_NO,PARTICULARS,DESCRIPTION,BC_AMOUNT,TC_AMOUNT,tax)values (?,'1','40000004','Backed Dated User Right Penalty',?,?,?)

select  bdr.id as backDateId,um.user_name as requester,upper(um.user_location) as agencylocation,
concat(am.agent_code,' - ',am.agent_shrt_name,' - ',am.agent_name) as homeAgent ,
mm.module_name as modules,fm.form_name as submodules,reason as reason,remarks as remarks,
bdr.created_by as created_by,to_char(bdr.created_date,'DD-MM-YYYY HH:MI') as created_date,
bdr.modified_by as modified_by,bdr.modified_date as modified_date,bdr.status as status,
bdr.regionhead as regionhead,TO_CHAR(bdr.created_date, 'DD-MM-YYYY HH:MI') as submissionDate, 
TO_CHAR(bdr.approved_date, 'DD-MM-YYYY HH:MI') as approvedDate,bdr.more_info_flag as moreInfoFlag,
ums.user_name as regionheadName,concat('BDAR',bdr.id) as  backDateReqNO,gh.invoice_no as invoiceno,
umap.user_name as approvedUser, case when withcharge = 't' then COALESCE(nullif(penality,'null'), '0')::numeric else 0 end as penality 
from backdate_access_request bdr  left join user_master um on um.user_id=bdr.requester   
left join user_master ums on ums.user_id=bdr.regionhead   
left join country_master cm on cm.country_code = bdr.agencylocation  
left join module_master mm on mm.module_code = bdr.modules 
left join form_master_new fm on fm.form_code = bdr.submodules  
left join generalinvoice_hdr gh on gh.backdateid = bdr.id   
left join  user_master umap on umap.user_id=bdr.approveuser 
left join agent_master am on am.agent_code =um.home_agent  where 1=1 