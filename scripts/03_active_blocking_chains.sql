SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT
r.session_id AS blocked_session_id,
r.blocking_session_id AS head_blocker_session_id,
r.wait_type,
r.wait_time / 1000 AS wait_seconds,
r.wait_resource,
DB_NAME(r.database_id) AS database_name,
SUBSTRING(st.text, (r.statement_start_offset / 2) + 1,
((CASE r.statement_end_offset
WHEN -1 THEN DATALENGTH(st.text)
ELSE r.statement_end_offset
END - r.statement_start_offset) / 2) + 1) AS blocked_query_text
FROM sys.dm_exec_requests AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS st
WHERE r.blocking_session_id <> 0
ORDER BY r.wait_time DESC;