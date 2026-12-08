-- Part profitability: revenue and margin per part
SELECT
    p.p_partkey                                         AS part_key,
    p.p_name                                            AS part_name,
    p.p_brand                                           AS brand,
    p.p_type                                            AS part_type,
    COUNT(DISTINCT l.l_orderkey)                        AS total_orders,
    SUM(l.l_quantity)                                   AS total_quantity,
    SUM(l.l_price * (1 - l.l_discount))                 AS revenue,
    SUM(l.l_price * (1 - l.l_discount))
        - SUM(ps.ps_supplycost * l.l_quantity)          AS margin
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.PART p
JOIN SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.LINEITEM l
    ON p.p_partkey = l.l_partkey
JOIN SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.PARTSUPP ps
    ON l.l_partkey = ps.ps_partkey
   AND l.l_suppkey = ps.ps_suppkey
GROUP BY 1, 2, 3, 4
