select ob.bl_no as blNo, ob.pol as pol, ob.fpod as pod, ob.voyage_code as voyage, ob.pol_agent as polAgent,
ob.delivery_agent as podAgent, ob.consigneecode as consigneeId, ob.shippercode as shipperId, 
ob.shippername as shipperName, obn.notify1_id as notifyParty, ob.client_id as bookingParty 
from outward_bls ob left join outward_bls_names obn using(bl_no) where bl_no = 'SFS25XSAAMB000875'?  
	

select * from outward_cntrs oc where bl_no = 'SFS25XSAAMB000875'


select * from container c where c.container_id ='45528'