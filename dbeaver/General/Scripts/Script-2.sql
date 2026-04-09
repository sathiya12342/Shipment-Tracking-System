 select bw.waiver_id as waiverId, bw.back_date_id as backDateId,  uc.user_name as waiverBy,to_char(bw.waiver_date, 'DD-MM-YYYY') as waiverDate,
    	       	    bw.original_penalty as oriPenalty, bw.waived_amount as waivedAmount,  
    	        	    bw.final_penalty as finalPenalty, bw.waiver_remarks as waiverRemarks,  
    	        	    um.user_name as requesterName, bdr.agencylocation as agencylocationName,  
    	        	    mm.module_name as modulesName, fm.form_name as submodulesName  ,
    	        	    umm.user_name as waiverBy,to_char(bw.waiver_date, 'DD-MM-YYYY') as waiverDate,
    	        	    from backdate_waiver bw  
    	        	    join backdate_access_request bdr on bdr.id = bw.back_date_id  
    	        	    join user_master um on um.user_id = bdr.requester 
    	        	    join user_master uc on uc.user_id=bw.waived_by
    	        	    join user_master umm on uc.user_id=bw.waived_modified_by
    	        	    join module_master mm on mm.module_code = bdr.modules  
    	        	    join form_master_new fm on fm.form_code = bdr.submodules  
    	    	where bw.waiver_id = ?;