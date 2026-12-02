# Windows Incident Timeline Reconstruction

**Phase:** 1 — repository setup and synthetic baseline  
**Lab platform:** Windows 10  
**Dataset:** Fictional training data only.

## Goal
Create a repeatable, evidence-led workflow for reconstructing a Windows incident timeline from Windows Event Logs, Registry artefacts, USB traces, Prefetch and file metadata. Demonstrate evidence handling, SHA-256 integrity checks, timestamp normalisation, correlation and clear reporting.

## Scenario
A fictional Windows 10 workstation may have experienced unusual account activity and a removable-media connection. The analyst must describe what the available artefacts support, what remains uncertain, and what further evidence is needed.

## Structure
- `data/`: synthetic CSV data and evidence register
- `evidence/`: placeholders for authorised lab evidence; contents are ignored by Git
- `scripts/`: timeline builder and read-only PowerShell helpers
- `timeline/`: generated chronological CSV
- `reports/`: report template

## Run the synthetic timeline builder
Requires Python 3.9+; no third-party packages.

```powershell
py .\scripts\build-timeline.py
```

Optional paths:
```powershell
py .\scripts\build-timeline.py --input data/sample-events.csv --output timeline/incident-timeline.csv
```

## Forensic cautions
- Preserve originals and analyse working copies where practical.
- Record acquisition method, date/time, timezone, operator and SHA-256.
- Matching SHA-256 hashes support byte-for-byte equality of the hashed copies; they do not independently prove provenance or pre-acquisition authenticity.
- A successful logon does not identify the person at the keyboard.
- USB enumeration does not prove files were copied.
- Prefetch, Amcache, Shimcache, RecentDocs and file timestamps have different meanings; none should be treated as standalone proof of a person's actions.
- Retain original timestamps and document timezone assumptions. Event record time is not necessarily action time.
- Correlate independent sources and record alternative explanations and limitations.

## Windows 10 scripts
The PowerShell helpers query selected event IDs, inventory a folder's metadata and calculate SHA-256 hashes. Run only on systems and files you own or are authorised to examine. Reading the Security log may require an elevated PowerShell session. Review scripts before running.

## GitHub safety
Do not publish raw disk images, memory captures, registry hives, EVTX logs, private documents, real usernames, hostnames, public IPs, device serials, tokens or passwords. Sanitise exports and screenshots. Inspect `git status` and staged files before every commit. Evidence folder contents are excluded by `.gitignore` by default.

## Roadmap
- [x] Phase 1: starter repository and synthetic dataset
- [ ] Phase 2: validate sample timeline and register
- [ ] Phase 3: collect a small authorised Windows 10 lab dataset
- [ ] Phase 4: parse and correlate real lab artefacts
- [ ] Phase 5: write findings and limitations
- [ ] Phase 6: publish sanitised portfolio version

Educational project only; follow applicable law, authorisation and organisational procedures.
