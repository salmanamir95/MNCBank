# Documentation Structure

All documentation follows the structure below. The `docs` folder is its root.

## Rules

1. **Document everything** that is built or decided, in the same change.
2. **Use this structure only.** Do not add, rename or renumber its folders without the project owner's approval.
3. **Create a folder when its first document is written.** A missing folder means nothing has been documented there yet.
4. **Document only what exists.** Never invent policies, test results, audit evidence, contracts or systems to fill a folder.
5. **Keep each document in one place.** If it is relevant to several folders, store it in the best match and link to it from the others.
6. **Group by business area** inside a folder when it helps, using the same names as in `Tables`: `location`, `branch`, `customer`, `account` and `rules`.
7. **Link every document** from the [start page](../../README.md), directly or through another document.

`README.md` and `project_progress.md` stay at the root of `docs`, because they cover the whole project.

## Where this project's documents go

| What is being documented | Folder |
|---|---|
| Tables, columns, code lists, format rules, diagrams of related tables | `05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries` |
| Database-wide rules and SQL standards | `05_DATABASE_ADMINISTRATION/01_Governance_and_Standards` |
| How the database is designed, and why | `05_DATABASE_ADMINISTRATION/03_Architecture_HLD_LLD_and_Diagrams` |
| Database users, roles and permissions | `05_DATABASE_ADMINISTRATION/07_Users_Roles_and_Access_Matrices` |
| Procedures, functions and changes to existing tables | `05_DATABASE_ADMINISTRATION/13_SQL_Development_and_Schema_Migrations` |
| Accounts, transfers, balances and how they stay correct | `05_DATABASE_ADMINISTRATION/15_Banking_Transaction_Integrity` |
| Database backup and restore | `05_DATABASE_ADMINISTRATION/08_Backup_Restore_and_Recovery` |
| Business requirements and banking rules | `03_SOFTWARE_DEVELOPMENT/02_Requirements_and_Business_Rules` |

Two folders cover data dictionaries: one under software development and one under database administration. This project uses the database administration one.

## In use now

| Folder | Contents |
|---|---|
| `00_IT_GOVERNANCE/08_Document_Control_and_Templates` | This document |
| `05_DATABASE_ADMINISTRATION/01_Governance_and_Standards` | `database.md` |
| `05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries` | `location`, `branch`, `customer`, `account` and `rules` |

## Full structure

```text
docs/
00_IT_GOVERNANCE/
  01_Policies_and_Standards/
  02_Architecture_and_Design_Principles/
  03_Risk_and_Exceptions/
  04_Asset_and_System_Registers/
  05_Change_Incident_Problem_Management/
  06_Service_Catalogue_and_SLAs/
  07_Audit_and_Compliance/
  08_Document_Control_and_Templates/
01_NETWORK/
  01_Architecture_and_Topology/
  02_IPAM_VLAN_DNS_DHCP/
  03_Routing_Switching_WAN/
  04_Firewall_and_Network_Access/
  05_VPN_and_Remote_Access/
  06_Device_Inventory_and_Baselines/
  07_Monitoring_and_Troubleshooting/
  08_Change_and_Upgrade_Runbooks/
  09_Network_DR_and_Test_Reports/
02_SECURITY/
  01_Security_Governance/
  02_IAM_PAM_and_Access_Reviews/
  03_SOC_SIEM_and_Logging/
  04_Incident_Response_and_Forensics/
  05_Vulnerability_and_Penetration_Testing/
  06_Application_and_API_Security/
  07_Encryption_Certificates_and_Keys/
  08_Data_Protection_and_Privacy/
  09_Payment_Security_If_Applicable/
  10_Security_Audit_Evidence/
03_SOFTWARE_DEVELOPMENT/
  01_Software_Development_Lifecycle/
  02_Requirements_and_Business_Rules/
  03_Architecture_HLD_LLD_ADR/
  04_API_and_Integration_Specifications/
  05_Database_and_Data_Dictionaries/
  06_Coding_and_Code_Review_Standards/
  07_CI_CD_and_DevSecOps/
  08_Testing_and_QA_Evidence/
  09_Release_and_Deployment/
  10_Application_Runbooks/
  11_Maintenance_and_Decommissioning/
04_IT_OPERATIONS/
  01_Server_and_OS_Management/
  02_Virtualization_and_Storage/
  03_Backup_and_Restore/
  04_Monitoring_and_Alerting/
  05_Batch_Jobs_and_Scheduling/
  06_Middleware_and_Shared_Services/
  07_Service_Desk_and_ITSM/
  08_Patching_and_Maintenance/
  09_Operations_Reports_and_Handover/
05_DATABASE_ADMINISTRATION/
  01_Governance_and_Standards/
  02_Database_Inventory_and_Ownership/
  03_Architecture_HLD_LLD_and_Diagrams/
  04_Schemas_ERDs_and_Data_Dictionaries/
  05_Installation_Provisioning_and_Configuration/
  06_Database_Security_and_Hardening/
  07_Users_Roles_and_Access_Matrices/
  08_Backup_Restore_and_Recovery/
  09_High_Availability_and_Replication/
  10_Disaster_Recovery_and_Test_Evidence/
  11_Performance_Monitoring_and_Tuning/
  12_Maintenance_Patching_and_Upgrades/
  13_SQL_Development_and_Schema_Migrations/
  14_Production_Change_and_Release_Packs/
  15_Banking_Transaction_Integrity/
  16_Reconciliation_and_Data_Migration/
  17_Incident_Runbooks_and_Troubleshooting/
  18_Audit_Evidence_and_Control_Reviews/
  19_Vendor_Support_and_Licensing/
  20_Decommissioning_and_Data_Disposal/
06_CROSS_TEAM_SERVICES/
  01_CMDB_and_System_Dependencies/
  02_Production_Readiness/
  03_Change_and_Release_Packs/
  04_Major_Incident_and_RCA/
  05_Integration_and_Connectivity_Matrix/
  06_End_to_End_Service_Maps/
07_BUSINESS_CONTINUITY_AND_DR/
  01_Business_Impact_Analysis/
  02_RTO_RPO_Register/
  03_DR_Architecture_and_Runbooks/
  04_Backup_Recovery_Validation/
  05_DR_Test_Plans_and_Reports/
  06_Remediation_and_Exercise_Records/
08_THIRD_PARTY_AND_VENDOR_MANAGEMENT/
  01_Vendor_Register_and_Contracts/
  02_Technical_Integration_Documentation/
  03_Security_Assessments/
  04_Support_and_Escalation/
  05_Continuity_and_Exit_Plans/
```
