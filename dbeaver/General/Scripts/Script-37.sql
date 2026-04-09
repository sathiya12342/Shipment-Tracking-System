 select * from rob_assign_hdr 
 select * from rob_assign_dtl

select * from get_rob_ldf_containers('WAHAI','WAHAI-W016','INGTI')

select booking_no as bookingNo, bl_no as blNo, container_no as containerNumber, 
              customer_name as customerName, vm.vendor_name as slotOp, vm2.vendor_name as stack, booking_type as bookingTypeView, true as select 
              from rob_assign_dtl d
              left join vendor_master vm on vm.vendor_code = d.slot_op
              left join vendor_master vm2 on vm2.vendor_code = d.stack
              where rob_id = ?
			 	select * from vendor_master vm limit 10  
			 	
			 	select count(*) from rob_assign_hdr rah 
			 		join rob_assign_dtl rad on rah.rob_id =rad.rob_id
              	where rah.ex_vessel=? and rah.ex_voyage=? and rah.ex_pot=?  and rad.bl_no=?
              		and approval_status = 'Approved' and rob_id != ?
              