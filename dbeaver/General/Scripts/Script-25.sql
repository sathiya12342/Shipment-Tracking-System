SELECT q.mrg_no as mrgV2No, q.agre_party_id as customer, q.pol_id as pol, q.pod_id as pod,  
         to_char(q.mrg_date,'dd/mm/yyyy') as mrgV2Date, to_char(q.valid_till,'dd/mm/yyyy') as validTill,  
         q.origin_id as origin, q.currency_code as currencyName, q.type as doType, q.cust_category as custCategory,  
         q.free_days as freeDays, q.status, q.address, q.special as special, q.cargo_type as cargoType,  
         q.other_charges as otCharge, q.soc as soc, q.detention_mrg_type as detentionmrgV2Type, q.pot_id as pot,  
         q.pot2_id as pot2, q.pot3_id as pot3,   
         q.bltype as bltype, q.service as service, q.operator as operator, q.service2 as service2, q.operator2 as operator2,  
         q.cargo_desc as cargoDesc, q.freight_term_remarks as freightRemarks, q.freight_requested as freightRequested,  
         q.destination_id as destination1, q.cargo_remarks as cargoRemarks, q.classval as classval, q.temp as temp,  
         q.vent_setting as ventsetting, q.humidity_setting as humiditySetting, q.mrg_remarks as mrgV2Remarks, q.customer_type as customerType, q.service3 as service3, q.operator3 as operator3, leg, q.service4 as service4, q.operator4 as operator4, q.pot4 as pot4,container_type as cntrType  
         FROM mrg_v2_hdr q order by q.mrg_no asc
         
         
         
         select * FROM mrg_v2_dtl 
         
         WHERE mrg_no = ? 
         DELETE FROM mrg_v2_dtl WHERE mrg_no = 'MRG-V2-00004';
			DELETE FROM mrg_v2_hdr WHERE mrg_no = 'MRG-V2-00004';
         
         
         with conType as (
    
     
   select  string_agg(DISTINCT mct.mapping_container_type, ',')  as mcontype from regexp_split_to_table(containertypes,',') c
   join m_container_type mct on mct.container_type=trim(c)
 
    
    
    )
    
    
     SELECT 
        S.sur_name::varchar AS chargeTypeName,
        sc.surcharge::varchar AS code,
        S.trid AS rowid,
       case when mcontype ilike '%D20%' then COALESCE(SUM(sc.d20), 0) else 0 end AS d20,
        case when mcontype ilike '%D40%' then  COALESCE(SUM(sc.d40), 0) else 0 end AS d40,
        case when mcontype ilike '%M20%' then COALESCE(SUM(sc.m20), 0) else 0 end AS m20,
       case when mcontype ilike '%M40%' then COALESCE(SUM(sc.m40), 0) else 0 end  AS m40,
        case when mcontype ilike '%R40%' then COALESCE(SUM(sc.r40), 0) else 0 end AS r40,
         case when mcontype ilike '%R20%' then  COALESCE(SUM(sc.r20), 0) else 0 end AS r20,
        COALESCE(sc.movement_type, '')::varchar AS movementType
    FROM slot_purchase_charges sc 
    LEFT JOIN surcharge_master S ON S.sur_code = sc.surcharge 
    CROSS JOIN conType ct
  --  WHERE sc.slot_purchase_code = p_code
     -- AND sc.surcharge IN ( 'SC0092','SC1127','SC0093','SC0191','SC0104','SC0200') -- Filter for relevant charges
    GROUP BY 
        S.sur_name, 
        sc.surcharge, 
        S.trid, 
        sc.movement_type,
        mcontype
    ORDER BY 
        S.trid;