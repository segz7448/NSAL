#!/usr/bin/env python3
"""Validate an NSAL CLA acceptance record (JSON). It never proves identity, consent or legal effect.

Usage: cla-record-check.py RECORD.json [--cla CLA.md] [--merge-time 2026-01-31T12:00:00Z]
                           [--mode completeness|enforce] [--compare OTHER.json ...]
Three different checks exist and the output names which ones ran:
  1. completeness   the record has every field with allowed values (always runs)
  2. checksum match cla_sha256 equals the SHA-256 of the CLA file given with --cla
  3. timing         accepted_at_utc is not later than --merge-time
Default mode "completeness" runs check 1 and, if given, 2 and 3. It must never be described as proof of 2 or 3
when --cla or --merge-time was omitted. Mode "enforce" fails unless --cla and --merge-time are both given.
Enforce mode is the design for the owner-approved private-record process (D6); the pull request acceptance statement check is active for new submissions since 2026-12-05 (see CLA.md, docs/cla-acceptance-process.md).
--compare reports a duplicate record_id or a conflicting record for the same account and contribution.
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


STRING_FIELDS = [k for k in REQUIRED if k != "scope"]
OPTIONAL_STRINGS = ("principal_name", "authority_evidence_ref")


def type_name(v):
    return "null" if v is None else type(v).__name__


def check_types(rec):
    """Named errors for wrong types. Runs before any value is used, so no TypeError can escape."""
    errs = []
    for k in REQUIRED:
        if k not in rec:
            errs.append("missing field: " + k)
            continue
        v = rec[k]
        if v is None:
            errs.append("field %s is null (a value is required)" % k)
        elif k == "scope":
            if not isinstance(v, list):
                errs.append("scope must be an array of strings (got %s)" % type_name(v))
            elif v == []:
                errs.append("missing field: scope")
            else:
                for n, e in enumerate(v):
                    if not isinstance(e, str):
                        errs.append("scope entry %d must be a string (got %s)" % (n, type_name(e)))
                    elif e.strip() == "":
                        errs.append("scope entry %d is empty" % n)
        elif not isinstance(v, str):
            errs.append("field %s must be a string (got %s)" % (k, type_name(v)))
        elif v.strip() == "":
            errs.append("missing field: " + k + (" (whitespace only)" if v else ""))
    for k in OPTIONAL_STRINGS:
        if k in rec and not isinstance(rec[k], str):
            errs.append("field %s must be a string when present (got %s)" % (k, type_name(rec[k])))
        elif k in rec and rec[k].strip() == "" and rec[k] != "" and rec.get("capacity") == "personal":
            errs.append("field %s is whitespace only (omit it or give a value)" % k)
    for k in rec:
        if k not in REQUIRED and k not in OPTIONAL_STRINGS:
            errs.append("unknown field: " + str(k))
    return errs


def read_cla(cla):
    try:
        with open(cla, "rb") as fh:
            return hashlib.sha256(fh.read()).hexdigest(), None
    except Exception as e:
        return None, "cannot read the --cla file %s: %s" % (cla, e)


def check(rec, cla=None, merge_time=None):
    errs = []
    if not isinstance(rec, dict):
        return ["record is not a JSON object"]
    errs = check_types(rec)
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
    if any(s not in SCOPES for s in rec["scope"]):
        errs.append("scope must list allowed values and not be empty")
    if rec["capacity"] != "personal":
        for k in ("principal_name", "authority_evidence_ref"):
            if not rec.get(k) or not rec[k].strip():
                errs.append(k + " is required when the contributor acts for an employer or client")
    try:
        at = parse_time(rec["accepted_at_utc"])
    except Exception as e:
        errs.append("accepted_at_utc: " + str(e))
        at = None
    if cla is not None:
        got, rerr = read_cla(cla)
        if rerr:
            errs.append(rerr)
        elif got != rec["cla_sha256"]:
            errs.append("cla_sha256 does not match the supplied CLA file (got %s)" % got)
    if merge_time is not None and not isinstance(merge_time, str):
        errs.append("merge time must be a string")
    elif merge_time is not None and at is not None:
        try:
            if at > parse_time(merge_time):
                errs.append("acceptance is later than the merge time")
        except Exception as e:
            errs.append("merge time: " + str(e))
    if "commercial-relicensing-as-part-of-project" in rec["scope"] and "maintainer-license" not in rec["scope"]:
        errs.append("relicensing scope requires maintainer-license scope")
    return errs


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 2
    path, cla, mt, mode, others = argv[0], None, None, "completeness", []
    i = 1
    while i < len(argv):
        if argv[i] == "--mode" and i + 1 < len(argv) and argv[i + 1] in ("completeness", "enforce"):
            mode = argv[i + 1]; i += 2; continue
        if argv[i] == "--compare" and i + 1 < len(argv):
            others.append(argv[i + 1]); i += 2; continue
        if argv[i] == "--cla" and i + 1 < len(argv):
            cla = argv[i + 1]; i += 2
        elif argv[i] == "--merge-time" and i + 1 < len(argv):
            mt = argv[i + 1]; i += 2
        else:
            print(__doc__); return 2
    try:
        with open(path, encoding="utf-8") as fh:
            rec = json.load(fh)
    except Exception as e:
        print("FAIL: cannot read record: %s" % e)
        return 1
    errs = check(rec, cla, mt)
    if mode == "enforce":
        if cla is None:
            errs.append("enforce mode requires --cla (the CLA version file)")
        if mt is None:
            errs.append("enforce mode requires --merge-time")
    for o in others:
        try:
            other = json.load(open(o))
        except Exception as e:
            errs.append("cannot read compared record %s: %s" % (o, e)); continue
        if not isinstance(other, dict) or not isinstance(rec, dict):
            continue
        if other.get("record_id") == rec.get("record_id"):
            errs.append("duplicate record_id %s in %s" % (rec.get("record_id"), o))
        elif (other.get("github_account"), other.get("contribution_ref")) == (rec.get("github_account"), rec.get("contribution_ref")):
            if any(other.get(k) != rec.get(k) for k in ("cla_sha256", "cla_version", "scope", "accepted_at_utc")):
                errs.append("conflicting records for the same account and contribution: %s" % o)
            else:
                errs.append("duplicate acceptance for the same account and contribution: %s" % o)
    for e in errs:
        print("FAIL: " + e)
    if errs:
        return 1
    print("ok: record is complete (this does not prove identity, consent or legal effect)")
    print("checked: completeness" + (", CLA checksum match" if cla else "") + (", acceptance before merge time" if mt else ""))
    nv = [n for n, v in (("CLA checksum match", cla), ("acceptance before merge time", mt)) if not v]
    print("NOT verified: identity, consent" + "".join(", " + n for n in nv) + " (mode: " + mode + "; this tool checks a record, it does not prove who the person is)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
