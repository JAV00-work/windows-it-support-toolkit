# Windows IT Support Toolkit



A lightweight PowerShell toolkit designed to help users and IT support technicians inspect Windows system health and investigate common performance concerns.



## About the Project



I created this project to move beyond simply learning about IT and start applying that knowledge to something practical.



The toolkit uses PowerShell and Windows system information to collect useful diagnostic details, monitor basic system performance, and make troubleshooting information easier to understand.



This project is also a hands-on learning environment where I can develop my scripting, troubleshooting, documentation, and problem-solving skills while building something that could eventually be useful in real IT support situations.



The toolkit is actively being developed, with an emphasis on keeping it lightweight, accessible, and easy to use.



## Current Features



### 1. System Health Check (`SystemHealth.ps1`)



Collects basic Windows system information to provide an overview of the computer.



- Computer name

- Windows operating system information

- Processor information

- Installed RAM

- C: drive storage capacity and available space

- System uptime



### 2. Performance Diagnostics (`performanceDiagnostics.ps1`)



Provides a snapshot of system performance and identifies processes consuming the most memory.



- Current CPU usage snapshot

- Memory usage percentage

- Total, used, and available RAM

- Configurable memory usage notifications

- Top 10 memory-consuming processes



**Note:** CPU process-level monitoring is still being investigated and is not currently considered a reliable feature.
## Technologies & Skills Demonstrated

## Getting Started

### Requirements
- Windows 10 or Windows 11
- Windows PowerShell 5.1 or later

### Installation
1. Open the [GitHub repository](https://github.com/JAV00-work/windows-it-support-toolkit).
2. Select **Code → Download ZIP**.
3. Extract the downloaded ZIP file.
4. Open the extracted project folder.

### Running the Scripts

Open PowerShell and navigate to the project directory.

To run the System Health Check:

```powershell
.\scripts\SystemHealth.ps1
```

To run Performance Diagnostics:

```powershell
.\scripts\performanceDiagnostics.ps1
```

These scripts are designed to collect diagnostic information without intentionally modifying system settings or terminating processes.

**Technologies**
- PowerShell
- Windows Management Instrumentation (WMI/CIM)
- Git and GitHub
- Windows operating system administration

**Skills Applied**
- System information gathering
- Performance monitoring
- Process inspection
- Working with system metrics and measurements
- Conditional logic and threshold-based alerts
- PowerShell scripting and automation
- Troubleshooting and error investigation
- Technical documentation
- Version control and source management

## Development Roadmap

Planned improvements for future versions:

- [ ] Interactive menu for easier navigation
- [ ] Network diagnostics and connectivity checks
- [ ] Improved CPU process monitoring
- [ ] Diagnostic report generation
- [ ] Additional troubleshooting utilities
- [ ] Improved error handling and user guidance

## Project Status

This project is currently in active development. Features and documentation will continue to evolve as new capabilities are implemented and tested.

