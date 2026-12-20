# tsql-enterprise-tuning-kit
A collection of generic diagnostic T-SQL scripts for finding slow queries, missing indexes, and blocking locks in SQL Server.

T-SQL Enterprise Performance & Tuning Kit

A curated collection of lightweight, read-only diagnostic T-SQL scripts for Microsoft SQL Server and Azure SQL. Built from 21+ years of optimizing high-volume ERP, Core Banking, and healthcare reporting databases.

📂 Included Diagnostic Scripts

• scripts/01_top_expensive_queries.sql — Identifies top CPU- and I/O-intensive queries from the plan cache.
• scripts/02_missing_indexes_dmv.sql — Surfaces high-impact missing indexes weighted by user seeks and average query cost.
• scripts/03_active_blocking_chains.sql — Detects real-time head blockers, wait types, and locked SQL statements.

⚠️ Safe Usage

All scripts query SQL Server Dynamic Management Views (sys.dm_*) in read-only mode (TRANSACTION ISOLATION LEVEL READ UNCOMMITTED) to avoid adding lock contention on production servers.

👤 Author

Abdus Salam — Senior .NET & SQL Architect | LinkedIn
