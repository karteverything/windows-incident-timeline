# Preliminary Digital Forensic Findings Report

**Case:** Windows Incident Timeline Reconstruction  
**System:** Synthetic Windows 10 workstation  
**Date examined:** 02 December 2026  
**Report status:** Preliminary
**Tools Used:** VS Code, Powershell, Python, Git

## 1. Authentication Activity

The Windows Security records show one successful logon (Event ID 4624) at 08:12:04, followed by two failed logon attempts (Event ID 4625) at 08:14:51 and 08:16:09.

These records establish that successful and unsuccessful authentication events occurred. They do not independently identify the person operating the workstation or establish malicious access.

## 2. USB Device Activity

The SetupAPI, USBSTOR and MountedDevices artefacts are consistent with USB mass-storage device installation, enumeration and volume mapping.

These findings support the presence of USB device activity. They do not establish which user connected the device or whether files were transferred.

## 3. File Activity

The synthetic records contain file metadata and a RecentDocs reference relating to `training-note.txt`.

These artefacts suggest activity involving the document. They do not establish that the document was copied to removable storage.

## 4. Limitations

The Registry timestamps in the synthetic dataset are illustrative timeline positions rather than independently established event times.

Further examination of file-system artefacts, shortcut files, Jump Lists, ShellBags and any available USB storage image would be necessary to investigate possible data transfer.

## 5. Preliminary Conclusion

The available synthetic evidence establishes authentication activity, USB-related artefacts and file-related records.

However, the available evidence is insufficient to conclude that data was copied to the USB device or that unauthorised data exfiltration occurred.

Further forensic examination is recommended.