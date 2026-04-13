with avgdisbursements as (
        select  
                p.StateFSAName || ' - ' || p.CountyFSAName AS County
                ,count(*) over() overall_count
                ,ROUND(sum(p.DisbursementAmount) / d.Total_Farm_Acres, 2) AS AvgDisbursementsPerAcre
       
        FROM MN_WI_IA_2022 p
            JOIN MN_WI_IA_Farm_Demographics_Payments d
                ON p.StateFSAName = d.StateName
                AND p.CountyFSAName = d.CountyName
        group by County
        order by AvgDisbursementsPerAcre desc
),

medianquartiles  as(
    select  
        MAX(CASE WHEN rank = 65  THEN AvgDisbursementsPerAcre END) AS Q1,-- these essentially just do a pivot.
        MAX(CASE WHEN rank = 130 THEN AvgDisbursementsPerAcre END) AS MedianAvgDisbursementsPerAcre,
        MAX(CASE WHEN rank = 195 THEN AvgDisbursementsPerAcre END) AS Q3
    From(
        select
            d.*
            ,ROW_NUMBER() OVER(order by AvgDisbursementsPerAcre) rank --  obtain metric median rank
        from avgdisbursements d
    )
    where round(overall_count/2,0) = rank-- this is  where the aggregation happens to find overall median. -- no it's not a perfect median but it works in our case where we only have 260 rows get off my  back.
        or rank in( 65, 195 ) --  this will find the 1st and 3rd quartiles and will pivot those up in  the next step,
)

select d.*, m.*, ((AvgDisbursementsPerAcre - MedianAvgDisbursementsPerAcre)/(Q3-Q1)) IQR_Score
from  avgdisbursements d,medianquartiles m
where IQR_Score  >= 1.5
