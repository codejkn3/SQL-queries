--write an SQL query that, for each event_type
-- that has been registered more than once, returns the difference between the 
--latest (i.e. the most recent in terms of time) and the second latest value
--. The table should be ordered by event_type
-- (in ascending order).
--
--For example, given the following data:
--   event_type | value      | time
--  ------------+------------+--------------------
--   2          | 5          | 2015-05-09 12:42:00
--   4          | -42        | 2015-05-09 13:19:57
--   2          | 2          | 2015-05-09 14:48:30
--   2          | 7          | 2015-05-09 12:54:39
--   3          | 16         | 2015-05-09 13:19:57
--   3          | 20         | 2015-05-09 15:01:09
--your query should return the following rowset:

--   event_type | value
--  ------------+-----------
--   2          | -5
--   3          | 4

WITH 
    latest_time AS 
    (   SELECT 
            * 
        FROM 
            (   SELECT 
                    event_type, 
                    value, 
                    TIME,
                    ROW_NUMBER () OVER (
                                    PARTITION BY 
                                        event_type
                                    ORDER BY
                                        TIME DESC ) rownum
                FROM 
                    events ) AS latest
        WHERE 
            rownum = 1
    ) 
    ,
    second_time AS 
    (   SELECT 
            * 
        FROM 
            (   SELECT 
                    event_type, 
                    value, 
                    TIME,
                    ROW_NUMBER () OVER (
                                    PARTITION BY 
                                        event_type
                                    ORDER BY
                                        TIME DESC ) rownum
                FROM 
                    events ) AS second
        WHERE 
            rownum = 2
    )
SELECT 
    latest_time.event_type, 
    (latest_time.value - second_time.value) AS value
FROM 
    latest_time
JOIN 
    second_time 
ON 
    second_time.event_type = latest_time.event_type
