with conType as (
    
     
   select  string_agg(DISTINCT mct.mapping_container_type, ',')  as mcontype from regexp_split_to_table('D20',',') c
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
      WHERE sc.surcharge IN ( 'SC0092','SC1127','SC0093','SC0191','SC0104','SC0200') -- Filter for relevant charges
    GROUP BY 
        S.sur_name, 
        sc.surcharge, 
        S.trid, 
        sc.movement_type,
        mcontype
    ORDER BY 
        S.trid;