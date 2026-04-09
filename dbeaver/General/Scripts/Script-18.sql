SELECT * 
FROM ratequotation_hdr  when pod_id='INTUT' and pol_id='LKCMB'

WHERE status IN ('Pending', 'Counter Offer', 'Requested For Extension');

SELECT 
    ratequotation_no, 
    pol_id, 
    pod_id, 
    status,
    CASE 
        WHEN (pol_id LIKE '%INTUT%' AND pod_id LIKE '%LKCMB%') OR (pol_id LIKE '%LKCMB%' AND pod_id LIKE '%INTUT%') 
        THEN 'Visible to ALL'
        ELSE 'Visible only to SCL0170 / SCL0221'
    END as logic_status
FROM ratequotation_hdr 
WHERE status IN ('Pending', 'Counter Offer', 'Requested For Extension')
ORDER BY logic_status;



 
select * from port_master limit 10

select * from user_master um 

select por_agent,* from ratequotation_hdr