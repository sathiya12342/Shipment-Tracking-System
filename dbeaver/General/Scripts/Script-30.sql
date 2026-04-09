

   select t.vesselid as vessel,t.voyagerouting as voyage, t.fromport as pot,t.bookingno as bookingNo,
   t.blno as blNo,t.bookingtypeview as bookingTypeView,cm.cust_name as customerName,
   string_agg(c.container_number,', ') as containerNumber
   from vw_get_trans_pending_list() t
   left join booking b on b.booking_no=t.bookingno
   left join customer_master cm on cm.cust_code=customer
   left join outward_cntrs oc on oc.bl_no = t.blno
   join container c on c.container_id=oc.cntr_no
   
  -- where  t.vesselid = ? and t.voyagerouting=? and t.fromport=?
    group by t.vesselid, t.voyagerouting, t.fromport, t.bookingno, t.blno, t.bookingtypeview, cm.cust_name 
   	order by t.bookingno
   	
   select *	from port_master where portcode='LKJCT'
   
   select * from trans_assign_dtl tad where ex_voyage='ITALUNIV-182E'
   select * from trans_assign_contdtl tac 
   	
SELECT 
    t.bookingno AS Booking Number, 
    t.blno AS BL Number, 
    t.bookingtypeview AS Booking Type, 
    cm.cust_name AS Customer Name, 
    c.container_number AS Container Number,   -- Actual physical container
    c.container_number AS Assigned Container, -- Initial-ah assignment-ku default value
    t.vesselid AS Ex-Vessel, 
    t.voyagerouting AS Ex-Voyage, 
    t.fromport AS Ex-Pot
FROM public.vw_get_trans_pending_list() t
INNER JOIN outward_bls ob ON ob.bl_no = t.blno
INNER JOIN outward_cntrs oc ON oc.bl_no = ob.bl_no
INNER JOIN container c ON c.container_id = oc.cntr_no
INNER JOIN booking b ON b.booking_no = t.bookingno
LEFT JOIN customer_master cm ON cm.cust_code = b.customer
WHERE t.vesselid = 'AKABUM' 
  AND t.voyagerouting = 'AKABUM-034E' 
  AND t.fromport = 'CMBTSAG'
ORDER BY t.bookingno, c.container_number;


select t.vesselid as vessel, t.voyagerouting as voyage, t.fromport as pot, 
	         t.bookingno as bookingNo,      
	         t.blno as blNo,                 
	         t.bookingtypeview as bookingTypeView, 
	         cm.cust_name as customerName,  
	         string_agg(c.container_number,', ') as containerNumber 
	         from vw_get_trans_pending_list() t
	         left join booking b on b.booking_no=t.bookingno
	         left join customer_master cm on cm.cust_code=customer
	         left join outward_cntrs oc on oc.bl_no = t.blno
	         join container c on c.container_id=oc.cntr_no
	         where t.vesselid = 'AKABUM'  and t.voyagerouting='AKABUM-034E' and t.fromport='CMBTSAG'
	         group by t.vesselid, t.voyagerouting, t.fromport, t.bookingno, t.blno, t.bookingtypeview, cm.cust_name 
	         order by t.bookingno;
   
select rob_id as robId, ex_vessel as exVessel, ex_voyage as exVoyage, vessel, voyage, pot, to_char(assigned_date, 'dd/mm/yyyy') as assigneddate from rob_assign_hdr order by assigned_date desc

select 'ROB' || lpad(h.rob_id::text, 3, '0') as robNo, string_agg(d.booking_no, ', ') as bookingNo,d.rob_id as robId, h.ex_vessel as exVessel, 
    h.ex_voyage as exVoyage,um.user_name as assignedBy,h.vessel, h.voyage, h.pot, to_char(h.assigned_date, 'dd/mm/yyyy') as assigneddate
from rob_assign_hdr h 
left join rob_assign_dtl d on d.rob_id = h.rob_id 
left join user_master um on um.user_id =h.assigned_by
group by h.rob_id,d.rob_id,h.ex_vessel,
    h.ex_voyage,assigned_by,  h.vessel, h.voyage,h.pot, h.assigned_date,um.user_name
order by h.assigned_date desc;      

select * from rob_assign_hdr

select 'ROB' || lpad(h.rob_id::text, 3, '0') as robNo, string_agg(d.booking_no, ', ') as bookingNo,d.rob_id as robId, h.ex_vessel as exVessel, 
			     h.ex_voyage as exVoyage,um.user_name as assignedBy,h.vessel, h.voyage, h.pot, to_char(h.assigned_date, 'dd/mm/yyyy') as assigneddate
			 from rob_assign_hdr h 
			 left join rob_assign_dtl d on d.rob_id = h.rob_id 
			 left join user_master um on um.user_id =h.assigned_by
			 group by h.rob_id,d.rob_id,h.ex_vessel,
			     h.ex_voyage,assigned_by,  h.vessel, h.voyage,h.pot, h.assigned_date,um.user_name
			 order by h.assigned_date desc