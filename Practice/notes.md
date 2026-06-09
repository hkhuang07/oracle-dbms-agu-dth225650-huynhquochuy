# NOTE FOR ORACLE DATABASE MANAGEMENT SYSTEM

## Config for Using Oracle sqldeveloper and OracleDB
Setup Path: C:/app/Admin/product/11.2.0/dbhome_1/NEWORK/ADMIN
> Edit Properties Security of the ADMIN directory:	
	- Group of user proces:
		* Authemticated Users: Full Control
>	[File need to Edit: ]
	- listener.ora: ROOT = <Computer name>
	- trustname.ora: ROOT = <Computer name>
>  Open services.msc
	- Start service: OracleOraDb11g_home11...
	- Start service: OracleServiceORCL
## Connection & Login
> Connection:
	- Connection name: sys
	- Username: sys
	- password: orcl > Save Password	
	
> Oracle:
	- Connection Type: Basic - Role: SYSDBA
	- Hostname: <Computername>
	- Port: 1521
	- SID: orcl
> Save 


#CMD Help If Oracle Cannot Access:

Microsoft Windows [Version 10.0.19045.5737]
(c) Microsoft Corporation. All rights reserved.

C:\Users\Admin>set ORACLE_SID=xe

C:\Users\Admin>sqlplus / as sysdba

SQL*Plus: Release 21.0.0.0.0 - Production on Tue May 5 19:11:14 2026
Version 21.3.0.0.0

Copyright (c) 1982, 2021, Oracle.  All rights reserved.

Connected to an idle instance.

SQL> ALTER SYSTEM REGISTER;
ALTER SYSTEM REGISTER
*
ERROR at line 1:
ORA-01034: ORACLE not available
Process ID: 0
Session ID: 0 Serial number: 0


SQL> STARTUP;
ORACLE instance started.

Total System Global Area 1610608792 bytes
Fixed Size                  9855128 bytes
Variable Size             385875968 bytes
Database Buffers         1207959552 bytes
Redo Buffers                6918144 bytes
Database mounted.
Database opened.
SQL> ALTER SYSTEM REGISTER;

System altered.

SQL>



* [Password DBMS: HK040103 ]
 
