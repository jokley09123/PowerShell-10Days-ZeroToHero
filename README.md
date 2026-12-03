# PowerShell – 10 Days: Zero to Hero

<p align="center">
  <img src="Screenshots/Project-Banner.png" alt="PowerShell 10 Days: Zero to Hero" width="100%" />
</p>

<p align="center">
  <strong>Learn • Practice • Automate • Improve</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Challenge-10%20Days-blue" />
  <img src="https://img.shields.io/badge/Platform-Windows%20Server%202022-0078D4" />
  <img src="https://img.shields.io/badge/Focus-System%20Administration-success" />
  <img src="https://img.shields.io/badge/Status-Completed-brightgreen" />
</p>

---



  # 1. Project Overview

 # Welcome to my PowerShell – 10 Days: Zero to Hero learning challenge.

This repository documents my practical journey of developing PowerShell skills for Windows Server administration, IT operations, troubleshooting, and automation.

# The challenge focuses on using PowerShell commands and scripts to manage Windows environments, automate administrative tasks, and solve practical system administration problems.

## 2. Project Objectives

- Develop practical PowerShell administration skills.
- Automate repetitive Windows administration tasks.
- Manage Active Directory users, groups, and Organizational Units.
- Administer DNS and Windows Server services.
- Manage files, folders, and NTFS permissions.
- Monitor and troubleshoot Windows environments.
- Build reusable PowerShell functions and scripts.
- Document practical work using GitHub.

## 3. 10-Day Learning Roadmap

| Day | Topic | Main Focus |
|---|---|---|
| 01 | PowerShell Fundamentals | Commands, versions, help, and execution policy |
| 02 | Objects, Pipelines & Filtering | Objects, pipelines, filtering, and sorting |
| 03 | File System & NTFS Permissions | File management, ACLs, and permissions |
| 04 | Processes, Services & Event Logs | Monitoring and troubleshooting |
| 05 | Network Administration | IP configuration, DNS resolution, and connectivity |
| 06 | Active Directory Automation | Users, groups, and Organizational Units |
| 07 | DNS Administration | DNS zones, records, troubleshooting, and backup |
| 08 | PowerShell Remoting | WinRM, remote sessions, and remote commands |
| 09 | Advanced PowerShell Scripting | Variables, loops, functions, and error handling |
| 10 | Department Setup Automation | Complete Windows Server automation project |

**Challenge Status: Completed**

## 4. Skills Practiced

- PowerShell command-line administration
- Windows Server 2022 administration
- Active Directory management
- DNS administration
- File and NTFS permissions management
- Network troubleshooting
- Windows Services and Process monitoring
- Windows Event Log analysis
- PowerShell Remoting
- PowerShell functions and scripting
- Administrative task automation
- Logging and report generation

## 5. Practical Labs

Each day contains practical exercises and documented results.

### Day 01 – PowerShell Fundamentals

- PowerShell versions and system information
- Cmdlet naming conventions
- Get-Command and Get-Help
- Windows Services
- Process management

### Day 02 – Objects, Pipelines & Filtering

- PowerShell objects
- Get-Member
- Select-Object
- Where-Object
- Sort-Object

### Day 03 – File System & NTFS Permissions

- Creating files and directories
- Copying and moving files
- Get-Acl and Set-Acl
- NTFS permissions

### Day 04 – Processes, Services & Event Logs

- Process management
- Windows Service management
- Event Log analysis
- System monitoring

### Day 05 – Network Administration

- IP configuration
- DNS resolution
- Network connectivity testing
- Network adapter monitoring

### Day 06 – Active Directory Automation

- Active Directory PowerShell module
- User management
- Group management
- Organizational Unit management

### Day 07 – DNS Administration

- DNS zone management
- DNS resource records
- DNS troubleshooting
- DNS client cache
- DNS zone export

### Day 08 – PowerShell Remoting

- WinRM configuration and verification
- Test-WSMan
- Enter-PSSession
- Invoke-Command
- Remote administration

### Day 09 – Advanced PowerShell Scripting

- Variables and data types
- Arrays
- Conditional statements
- For and While loops
- Functions
- Error handling

### Day 10 – Department Setup Automation

The final project combines PowerShell scripting and Windows Server administration into one practical automation workflow.

**Project Configuration:**

| Setting | Value |
|---|---|
| Domain | Abdirhman.local |
| Department | Finance |
| Base Folder | C:\CompanyData |
| Department Folder | C:\CompanyData\Finance |
| Input Source | Users.csv |
| Security Group | GG_Finance_Modify |
| Environment | Windows Server 2022 |

**Project Features:**

1. Validate CSV input and configuration.
2. Create and manage Active Directory Organizational Units.
3. Create a department security group.
4. Create users from CSV input.
5. Add users to the department group.
6. Create the department folder.
7. Configure NTFS Modify permissions.
8. Generate project logs and a department report.
9. Execute the workflow through a main controller script.
10. Verify the final configuration.

## 6. Final Project Results

The Department Setup Automation project was executed and verified in my Windows Server 2022 lab.

| Verification | Result |
|---|---|
| Input validation | Successful |
| Active Directory users | 3 |
| Security group members | 3 |
| Department folder | Created |
| NTFS group permission | Modify |
| Report generation | Successful |
| Main controller script | Completed |

**Execution Result:**

```text
=== DEPARTMENT SETUP AUTOMATION ===

[1] Validating input...
Validation successful.

[2] Configuring Active Directory...

[3] Processing department users...

[4] Configuring department folder...

[5] Generating department report...

=== PROJECT COMPLETED ===
```

## 7. Tools & Technologies

| Technology | Purpose |
|---|---|
| Windows Server 2022 | Server administration |
| Windows PowerShell 5.1 | Scripting and automation |
| VMware Workstation Pro | Virtual lab environment |
| Windows 11 | Client environment |
| Active Directory | Identity and access management |
| DNS | Name resolution |
| GitHub | Documentation and project version control |

## 8. Repository Structure

```text
PowerShell-10Days-ZeroToHero/
│
├── README.md
│
├── Days/
│   ├── Day-01-Fundamentals/
│   ├── Day-02-Objects-Pipelines/
│   ├── Day-03-FileSystem-NTFS/
│   ├── Day-04-Processes-Services-Logs/
│   ├── Day-05-Network-Administration/
│   ├── Day-06-Active-Directory/
│   ├── Day-07-DNS-Administration/
│   ├── Day-08-PowerShell-Remoting/
│   ├── Day-09-Advanced-Scripting/
│   └── Day-10-Final-Project/
│       ├── README.md
│       ├── Scripts/
│       │   ├── Main.ps1
│       │   └── Modules/
│       │       ├── ActiveDirectory.ps1
│       │       ├── Reporting.ps1
│       │       └── Validation.ps1
│       ├── Input/
│       │   └── Users.csv
│       ├── Reports/
│       └── Screenshots/
│
└── Screenshots/
```

## 9. Learning Philosophy

**Learn by doing. Document every lab. Build practical skills.**

This challenge represents my commitment to continuous learning and professional development in System Administration and IT Automation.

Completing these practical exercises has helped me strengthen my understanding of PowerShell and its role in Windows Server administration.

---

**Project:** PowerShell – 10 Days: Zero to Hero  
**Focus:** System Administration & Automation  
**Platform:** Windows Server 2022  
**Author:** Abdirahman Abdulahi Kasim

Learn • Practice • Automate • Improve
