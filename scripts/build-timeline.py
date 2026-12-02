#!/usr/bin/env python3
"""Sort event records by ISO-8601 timestamp and add a UTC timestamp."""
import argparse, csv
from datetime import datetime, timezone
from pathlib import Path

def main():
    root = Path(__file__).resolve().parents[1]
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input", default=str(root / "data" / "sample-events.csv"))
    p.add_argument("--output", default=str(root / "timeline" / "incident-timeline.csv"))
    a = p.parse_args()
    required = ["timestamp","event_id","source","event_type","description",
                "artifact_reference","time_basis","confidence","interpretation","limitations"]
    with open(a.input, newline="", encoding="utf-8-sig") as f:
        reader = csv.DictReader(f)
        missing = set(required) - set(reader.fieldnames or [])
        if missing: raise SystemExit("Missing columns: " + ", ".join(sorted(missing)))
        rows = []
        for n, row in enumerate(reader, 2):
            try:
                dt = datetime.fromisoformat(row["timestamp"].strip().replace("Z","+00:00"))
                if dt.tzinfo is None: raise ValueError("timezone offset required")
            except ValueError as e: raise SystemExit(f"Bad timestamp on CSV line {n}: {e}")
            row["timestamp_utc"] = dt.astimezone(timezone.utc).isoformat(timespec="seconds")
            row["_sort"] = dt
            rows.append(row)
    rows.sort(key=lambda x: (x["_sort"], x["source"], x["event_id"]))
    fields = ["timestamp","timestamp_utc"] + required[1:]
    Path(a.output).parent.mkdir(parents=True, exist_ok=True)
    with open(a.output, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields); w.writeheader()
        for row in rows: w.writerow({k: row.get(k,"") for k in fields})
    print(f"Processed {len(rows)} records. Timeline: {a.output}")

if __name__ == "__main__": main()
