#!/usr/bin/env python3
"""Validate an NSAL CLA acceptance record (JSON). Completeness only; it does not prove identity.

Usage: cla-record-check.py RECORD.json [--cla CLA.md] [--merge-time 2026-01-31T12:00:00Z]
Exit 0 when valid, 1 when invalid, 2 on bad usage.
"""
import hashlib, json, re, sys
from datetime import datetime, timezone

REQUIRED = ["record_id", "contributor_legal_name", "github_account", "contact_private_ref",
            "repository", "cla_version", "cla_sha256", "accepted_at_utc", "method",
            "contribution_ref", "capacity", "scope", "recorded_by"]
METHODS = {"signing-service", "signed-agreement-private-storage",
           "signed-commit-with-recorded-signoff", "other-owner-approved"}
SCOPES = {"project-license", "maintainer-license",
          "commercial-relicensing-as-part-of-project", "patent-license"}
CAPS = {"personal", "employer", "client"}


def parse_time(s):
    if not isinstance(s, str) or not s.endswith("Z"):
        raise ValueError("time must be ISO 8601 UTC ending in Z")
    return datetime.strptime(s, "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc)


def check(rec, cla=None, merge_time=None):
    errs = []
    if not isinstance(rec, dict):
        return ["record is not a JSON object"]
    for k in REQUIRED:
        v = rec.get(k)
        if v is None or v == "" or v == []:
            errs.append("missing field: " + k)
    for k in rec:
        if k not in REQUIRED and k not in ("principal_name", "authority_evidence_ref"):
            errs.append("unknown field: " + k)
    if errs:
        return errs
    if not re.fullmatch(r"[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+", rec["repository"]):
        errs.append("repository must look like owner/name")
    if not re.fullmatch(r"[0-9a-f]{64}", rec["cla_sha256"]):
        errs.append("cla_sha256 must be 64 lowercase hex characters")
    if rec["method"] not in METHODS:
        errs.append("method is not an allowed value")
    if rec["capacity"] not in CAPS:
        errs.append("capacity must be personal, employer or client")
    if not isinstance(rec["scope"], list) or not rec["scope"] or any(s not in SCOPES for s in rec["scope"]):
        errs.append("scope must list allowed values and not be empty")
    if rec["capacity"] != "personal":
        for k in ("principal_name", "authority_evidence_ref"):
            if not rec.get(k):
                errs.append(k + " is required when the contributor acts for an employer or client")
    try:
        at = parse_time(rec["accepted_at_utc"])
    except Exception as e:
        errs.append("accepted_at_utc: " + str(e))
        at = None
    if cla is not None:
        got = hashlib.sha256(open(cla, "rb").read()).hexdigest()
        if got != rec["cla_sha256"]:
            errs.append("cla_sha256 does not match the supplied CLA file (got %s)" % got)
    if merge_time is not None and at is not None:
        try:
            if at > parse_time(merge_time):
                errs.append("acceptance is later than the merge time")
        except Exception as e:
            errs.append("merge time: " + str(e))
    if "commercial-relicensing-as-part-of-project" in rec.get("scope", []) and "maintainer-license" not in rec.get("scope", []):
        errs.append("relicensing scope requires maintainer-license scope")
    return errs


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 2
    path, cla, mt = argv[0], None, None
    i = 1
    while i < len(argv):
        if argv[i] == "--cla" and i + 1 < len(argv):
            cla = argv[i + 1]; i += 2
        elif argv[i] == "--merge-time" and i + 1 < len(argv):
            mt = argv[i + 1]; i += 2
        else:
            print(__doc__); return 2
    try:
        rec = json.load(open(path))
    except Exception as e:
        print("FAIL: cannot read record: %s" % e)
        return 1
    errs = check(rec, cla, mt)
    for e in errs:
        print("FAIL: " + e)
    if errs:
        return 1
    print("ok: record is complete (this does not prove identity or legal effect)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
