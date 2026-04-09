 select * from vw_get_trans_pending_list() t  
    --where t.vesselid = ? and t.voyagerouting = ? and t.fromport = ?  
    and EXISTS (select 1 from vw_get_c ontainer_movement_list_new('') m  
                where m.slno = 1 and m.movementcode = 'LDF')
			
                
                
           select t.vesselid as vessel, t.voyagerouting as voyage, t.fromport as pot,  
           t.bookingno as bookingNo, t.blno as blNo, t.bookingtypeview as bookingTypeView,  
           cm.cust_name as customerName, string_agg(c.container_number, ', ') as containerNumber  
    from vw_get_trans_pending_list() t  
    left  join booking b  on b.booking_no = t.bookingno  
    left  join customer_master cm  on cm.cust_code = b.customer  
    left  join outward_cntrs oc  on oc.bl_no = t.blno  
     join container c  on c.container_id = oc.cntr_no  
   -- where t.vesselid = ? and t.voyagerouting = ? and t.fromport = ?  
     
      and (select s.cms_codes_id  
           from t_container_status s  
           where s.container_id = c.container_id  
           order by s.container_status_id desc limit 1) = 'LDF'  
    group by t.vesselid, t.voyagerouting, t.fromport, t.bookingno, t.blno, t.bookingtypeview, cm.cust_name  
    order by t.bookingno;
      
      
     WITH LatestStatus AS (  
        SELECT DISTINCT ON (container_id) container_id, cms_codes_id  
        FROM t_container_status  
        ORDER BY container_id, container_status_id DESC  
    )  
    SELECT t.vesselid as vessel, t.voyagerouting as voyage, t.fromport as pot,  
           t.bookingno as bookingNo, t.blno as blNo, t.bookingtypeview as bookingTypeView,  
           cm.cust_name as customerName, string_agg(c.container_number, ', ') as containerNumber  
    FROM vw_get_trans_pending_list() t  
    LEFT JOIN booking b ON b.booking_no = t.bookingno  
    LEFT JOIN customer_master cm ON cm.cust_code = b.customer  
    LEFT JOIN outward_cntrs oc ON oc.bl_no = t.blno  
    JOIN container c ON c.container_id = oc.cntr_no  
    JOIN LatestStatus ls ON ls.container_id = c.container_id  
    WHERE t.vesselid = ZGTY-25049W AND t.voyagerouting = ? AND t.fromport = ?  
      AND ls.cms_codes_id = 'LDF'  
    GROUP BY t.vesselid, t.voyagerouting, t.fromport, t.bookingno, t.blno, t.bookingtypeview, cm.cust_name  
    ORDER BY t.bookingno;
     
     onboard
                
