SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT TOP 25
qs.total_elapsed_time / 1000 AS total_elapsed_ms,
(qs.total_elapsed_time / qs.execution_count) / 1000 AS avg_elapsed_ms,
qs.total_worker_time / 1000 AS total_cpu_ms,
qs.total_logical_reads,
qs.execution_count,
DB_NAME(st.dbid) AS database_name,
SUBSTRING(st.text, (qs.statement_start_offset / 2) + 1,
((CASE qs.statement_end_offset
WHEN -1 THEN DATALENGTH(st.text)
ELSE qs.statement_end_offset
END - qs.statement_start_offset) / 2) + 1) AS query_text,
qs.last_execution_time
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
ORDER BY qs.total_logical_reads DESC;