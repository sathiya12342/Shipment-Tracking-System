 select bar.id as backDateId, um.user_name as requesterName,  
        bar.agencylocation as agencylocationName, mm.module_name as modulesName,  
        fm.form_name as submodulesName, bar.penality as oriPenalty  
        from backdate_access_request bar  
        left join user_master um on um.user_id = bar.requester  
        left join module_master mm on mm.module_code = bar.modules  
        left join form_master_new fm on fm.form_code = bar.submodules  
        where bar.id ='12' ?
        
        select * from backdate_access_request bar 
        
        select bw.waiver_id as waiverId, bw.back_date_id as backDateId,  uc.user_name as waiverBy,to_char(bw.waiver_date, 'DD-MM-YYYY') as waiverDate,
    	    bw.original_penalty as oriPenalty, bw.waived_amount as waivedAmount,  
    	    bw.final_penalty as finalPenalty, bw.waiver_remarks as waiverRemarks,  
    	    um.user_name as requesterName, bdr.agencylocation as agencylocationName,  
    	    mm.module_name as modulesName, fm.form_name as submodulesName  
    	    from backdate_waiver bw  
    	    join backdate_access_request bdr on bdr.id = bw.back_date_id  
    	    join user_master um on um.user_id = bdr.requester 
    	    join user_master uc on uc.user_id=bw.waived_by
    	    join module_master mm on mm.module_code = bdr.modules  
    	    join form_master_new fm on fm.form_code = bdr.submodules  
    	    
    	    
    	    alter table backdate_waiver 
   add column waiver_modified_date timestamp 
   ALTER TABLE backdate_waiver
DROP COLUMN waiver_modified_date;
   
    select bw.waiver_id as waiverId, bw.back_date_id as backDateId,  uc.user_name as waiverBy,to_char(bw.waiver_date, 'DD-MM-YYYY') as waiverDate,
    	       	    bw.original_penalty as oriPenalty, bw.waived_amount as waivedAmount,  
    	        	    bw.final_penalty as finalPenalty, bw.waiver_remarks as waiverRemarks,  
    	        	    um.user_name as requesterName, bdr.agencylocation as agencylocationName,  
    	        	    mm.module_name as modulesName, fm.form_name as submodulesName  ,
    	        	    umm.user_name as modifiedBy,to_char(bw.waiver_modified_date, 'DD-MM-YYYY') as modifiedDate
    	        	    from backdate_waiver bw  
    	        	    join backdate_access_request bdr on bdr.id = bw.back_date_id  
    	        	    join user_master um on um.user_id = bdr.requester 
    	        	    join user_master uc on uc.user_id=bw.waived_by
    	        	    left join user_master umm on umm.user_id=bw.waived_modified_by
    	        	    join module_master mm on mm.module_code = bdr.modules  
    	        	    join form_master_new fm on fm.form_code = bdr.submodules  
    	    	where bw.waiver_id = ?;
    
    
    
    
    select 
    bw.waiver_id as waiverId, 
    'BDW' || bw.waiver_id as waiverNo,
    bw.back_date_id as backDateId,  
    uc.user_name as waiverBy,
    to_char(bw.waiver_date, 'DD-MM-YYYY') as waiverDate,
    bw.original_penalty as oriPenalty, 
    bw.waived_amount as waivedAmount,  
    bw.final_penalty as finalPenalty, 
    bw.waiver_remarks as waiverRemarks,  
    um.user_name as requesterName, 
    bdr.agencylocation as agencylocationName,  
    mm.module_name as modulesName, 
    fm.form_name as submodulesName,
    umm.user_name as modifiedBy, -- Modifier name fetch panna
    to_char(bw.waiver_modified_date, 'DD-MM-YYYY') as modifiedDate
from backdate_waiver bw  
join backdate_access_request bdr on bdr.id = bw.back_date_id  
join user_master um on um.user_id = bdr.requester 
join user_master uc on uc.user_id = bw.waived_by
left join user_master umm on umm.user_id = bw.waived_modified_by -- Left join use pannunga (Safe logic)
join module_master mm on mm.module_code = bdr.modules  
join form_master_new fm on fm.form_code = bdr.submodules  
order by bw.waiver_id desc
select *  from backdate_waiver_files


create table backdate_waiver_files (
    file_id serial primary key,
    waiver_id integer references backdate_waiver(waiver_id),
    filename varchar(255),
    filepath text,
    created_date timestamp default now()
);