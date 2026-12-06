#!/usr/bin/env python3
"""Validate the current verification record of NSAL (legal/FINAL-AUDIT-REPORT.md).

Offline mode (default): formats, uniqueness, internal consistency, the CHANGELOG entry,
stale values in current documents, local checksums and local Git relationships.
It never claims to have checked GitHub.

Online mode (--online, or NSAL_ONLINE=1 in nsal-check.sh): also checks the recorded run,
job, commit and branch list against the public GitHub API (no secret needed; GITHUB_TOKEN is used only if set,
to raise the rate limit). If the API cannot be reached or answers with incomplete data the
check FAILS; it never reports online success without having checked.
Tests mock the API with --fixtures DIR holding run.json, jobs.json and compare.json
plus branches.json (the same shapes the GitHub API returns); the regression suite never needs the network.

Usage: nsal-verify-record.py <repo-dir> [--online] [--fixtures DIR]
Exit: 0 all checks passed, 1 at least one FAIL.
"""
import hashlib, json, os, re, subprocess, sys, urllib.error, urllib.request

REPO = "segz7448/NSAL"
WORKFLOW = "documentation-check"
try:
    MAX_AHEAD = int(os.environ.get("NSAL_MAX_COMMITS_AHEAD", "3"))
    if MAX_AHEAD < 0:
        raise ValueError
except ValueError:
    print("FAIL: NSAL_MAX_COMMITS_AHEAD must be a non-negative whole number, got '%s'" % os.environ.get("NSAL_MAX_COMMITS_AHEAD"))
    sys.exit(1)
SHA = re.compile(r"^[0-9a-f]{40}$")
fails = []


def fail(msg):
    fails.append(msg)
    print("FAIL: " + msg)


def read(path):
    try:
        with open(path, encoding="utf-8") as f:
            return f.read()
    except OSError:
        return None


def sha256(path):
    try:
        with open(path, "rb") as f:
            return hashlib.sha256(f.read()).hexdigest()
    except OSError:
        return None


def sections(text, level):
    """Split text on headings of exactly this level; return list of (heading, body)."""
    pat = re.compile(r"^" + "#" * level + r" (?!#)(.*)$", re.M)
    ms = list(pat.finditer(text))
    out = []
    for i, m in enumerate(ms):
        end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
        out.append((m.group(1).strip(), text[m.end():end]))
    return out


def main():
    args = [a for a in sys.argv[1:]]
    if not args:
        print(__doc__)
        return 2
    d = args[0]
    online = "--online" in args
    fixtures = None
    if "--fixtures" in args:
        fixtures = args[args.index("--fixtures") + 1]
        online = True
    report = read(os.path.join(d, "legal/FINAL-AUDIT-REPORT.md"))
    if report is None:
        fail("legal/FINAL-AUDIT-REPORT.md is missing")
        return 1

    # 1. exactly one current verification section; historical sections are not current
    h2 = sections(report, 2)
    cur = [(h, b) for h, b in h2 if h.lower().startswith("current verification")]
    if len(cur) == 0:
        fail("final audit report has no current verification section")
        return 1
    if len(cur) > 1:
        fail("final audit report has %d current verification sections, expected exactly one" % len(cur))
        return 1
    heading, body = cur[0]
    if re.search(r"historical|superseded|earlier", heading, re.I):
        fail("the current verification section is labelled historical")
    # the current record ends at the first sub-heading (sub-headings hold historical records)
    first_sub = re.search(r"^### ", body, re.M)
    record_text = body[:first_sub.start()] if first_sub else body
    hist_text = body[first_sub.start():] if first_sub else ""
    hist_text += "\n".join(b for h, b in h2 if re.search(r"historical", h, re.I))
    for h3, b3 in sections(report, 3):
        if re.search(r"historical", h3, re.I):
            hist_text += "\n" + b3

    # 2. parse the table; every label exactly once
    rows = {}
    for line in record_text.splitlines():
        m = re.match(r"^\|\s*([^|]+?)\s*\|\s*(.*?)\s*\|\s*$", line)
        if not m or m.group(1) in ("Item",) or set(m.group(1)) <= set("-: "):
            continue
        k = m.group(1)
        if k in rows:
            fail("current verification records '%s' more than once" % k)
        rows[k] = m.group(2)
    need = ["Main head verified", "CI on main", "CI head SHA", "CI conclusion", "Required job", "Tests",
            "Tracked files", "Root LICENSE SHA-256", "rc5/LICENSE SHA-256", "rc4/LICENSE SHA-256", "rc3/LICENSE SHA-256",
            "RC2 LICENSE SHA-256", "Tags", "Releases", "Required status check", "This commit"]
    for k in need:
        if k not in rows:
            fail("current verification lacks the row '%s'" % k)
    if fails:
        return 1

    # 3. field formats
    m = re.search(r"`([0-9a-f]{40}|[^`]*)`", rows["Main head verified"])
    main_sha = m.group(1) if m else ""
    if not SHA.match(main_sha):
        fail("recorded main commit is not a full 40-character SHA: '%s'" % main_sha)
    m = re.search(r"`([^`]*)`", rows["CI head SHA"])
    ci_sha = m.group(1) if m else ""
    if not SHA.match(ci_sha):
        fail("recorded CI head SHA is not a full 40-character SHA: '%s'" % ci_sha)
    elif SHA.match(main_sha) and ci_sha != main_sha:
        fail("the recorded CI run ran on %s, not on the recorded main commit %s" % (ci_sha, main_sha))
    runs = re.findall(r"https://github\.com/([^/\s]+/[^/\s]+)/actions/runs/(\d+)", rows["CI on main"])
    if len(runs) != 1:
        fail("current verification must give exactly one CI run URL (https://github.com/%s/actions/runs/<id>)" % REPO)
        run_id = None
    else:
        if runs[0][0] != REPO:
            fail("the recorded CI run belongs to %s, not %s" % (runs[0][0], REPO))
        run_id = runs[0][1]
        if not re.fullmatch(r"\d{8,12}", run_id):
            fail("the recorded CI run identifier '%s' is not a valid run id" % run_id)
    if SHA.match(main_sha) and main_sha[:7] not in rows["CI on main"]:
        fail("the 'CI on main' row does not name the recorded commit %s" % main_sha[:7])
    if not re.match(r"(?i)^\**success\**\b", rows["CI conclusion"].strip()):
        fail("the recorded CI conclusion is not success: '%s'" % rows["CI conclusion"])
    if not re.search(r"\*?\*?success", rows["CI on main"], re.I):
        fail("the 'CI on main' row does not state a successful conclusion")
    if "`%s`" % WORKFLOW not in rows["CI on main"]:
        fail("the 'CI on main' row does not name the required workflow `%s`" % WORKFLOW)
    if "`check`" not in rows["Required job"]:
        fail("the required job `check` is not recorded")
    elif not re.search(r"success", rows["Required job"], re.I):
        fail("the required job `check` is not recorded as successful")
    mt = re.search(r"(\d+) of (\d+)", rows["Tests"])
    if not mt:
        fail("current verification records no valid test count ('<n> of <total>')")
        tests = None
    else:
        a, b = int(mt.group(1)), int(mt.group(2))
        tests = (a, b)
        if b == 0 or a != b:
            fail("the recorded test count %d of %d is not a complete passing run" % (a, b))
    if not re.fullmatch(r"\d+", rows["Tracked files"].strip()):
        fail("the tracked file count '%s' is not a number" % rows["Tracked files"])
    for k in ("Tags", "Releases"):
        if not re.fullmatch(r"\d+", rows[k].strip()):
            fail("the %s count '%s' is not a number" % (k.lower(), rows[k]))
    if "`check`" not in rows["Required status check"]:
        fail("the required status check `check` is not recorded")
    if not re.search(r"cannot record the CI", rows["This commit"]):
        fail("current verification does not say the report cannot record the CI of its own commit")

    # 4. licence checksums against the actual files
    files = {"Root LICENSE SHA-256": "LICENSE", "rc5/LICENSE SHA-256": "rc5/LICENSE", "rc4/LICENSE SHA-256": "rc4/LICENSE",
             "rc3/LICENSE SHA-256": "rc3/LICENSE", "RC2 LICENSE SHA-256": "versions/rc2/LICENSE"}
    rec = {}
    for label, path in files.items():
        m = re.search(r"`([0-9a-f]{64})`", rows[label])
        if not m:
            fail("%s is not a 64-character SHA-256" % label)
            continue
        rec[label] = m.group(1)
        actual = sha256(os.path.join(d, path))
        if actual is None:
            fail("%s is missing" % path)
        elif actual != m.group(1):
            fail("recorded %s %s differs from the actual %s" % (label, m.group(1), actual))
    if rec.get("Root LICENSE SHA-256") and rec.get("rc5/LICENSE SHA-256") and rec["Root LICENSE SHA-256"] == rec["rc5/LICENSE SHA-256"]:
        fail("recorded root LICENSE and rc5/LICENSE checksums are equal, but the root is NSAL 1.0 and rc5/LICENSE is the preserved RC5 candidate")
    if rec.get("Root LICENSE SHA-256") and rec.get("rc4/LICENSE SHA-256") and rec["Root LICENSE SHA-256"] == rec["rc4/LICENSE SHA-256"]:
        fail("recorded root LICENSE and rc4/LICENSE checksums are equal, but the root is NSAL 1.0")
    if rec.get("Root LICENSE SHA-256") and rec.get("rc3/LICENSE SHA-256") and rec["Root LICENSE SHA-256"] == rec["rc3/LICENSE SHA-256"]:
        fail("recorded root LICENSE and rc3/LICENSE checksums are equal, but the root is NSAL 1.0")

    # 5. a historical record must not be presented as current
    if SHA.match(main_sha) and main_sha in hist_text:
        fail("the recorded current main commit %s also appears in a record labelled historical (old record presented as current)" % main_sha)
    if run_id and run_id in hist_text:
        fail("the recorded current CI run %s also appears in a record labelled historical (old record presented as current)" % run_id)
    short = re.search(r"\(main ([0-9a-f]{7,40})", heading)
    if not short:
        fail("the current verification heading does not name the main commit")
    elif SHA.match(main_sha) and not main_sha.startswith(short.group(1)):
        fail("the current verification heading names %s but the record is for %s" % (short.group(1), main_sha[:7]))

    # 6. CHANGELOG synchronization entry agrees with the record
    cl = read(os.path.join(d, "CHANGELOG.md")) or ""
    entries = re.findall(r"^- Final verification synchronization.*?(?=^- |^## |\Z)", cl, re.M | re.S)
    if len(entries) != 1:
        fail("CHANGELOG.md must hold exactly one 'Final verification synchronization' entry, found %d" % len(entries))
    else:
        e = entries[0]
        if SHA.match(main_sha) and main_sha not in e:
            fail("the CHANGELOG synchronization entry does not record main %s" % main_sha)
        if run_id and ("actions/runs/" + run_id) not in e:
            fail("the CHANGELOG synchronization entry does not record CI run %s" % run_id)
        if SHA.match(ci_sha) and ci_sha not in e:
            fail("the CHANGELOG synchronization entry does not record the CI head SHA %s" % ci_sha)
        if "`check`" not in e:
            fail("the CHANGELOG synchronization entry does not record the job `check`")
        if tests and ("%d of %d" % tests) not in e:
            fail("the CHANGELOG synchronization entry does not record %d of %d fixtures" % tests)

    # 7. stale current assertions in other current documents
    for f in ("GOVERNANCE.md", "README.md", "legal/RELEASE-READINESS.md", "legal/AUDIT-PACKAGE.md", "legal/FULL-REPOSITORY-AUDIT.md"):
        t = read(os.path.join(d, f)) or ""
        for line in t.splitlines():
            for sent in re.split(r"(?<=[.;])\s+", line):
                if re.search(r"historical|superseded|earlier|previous", sent, re.I):
                    continue
                for m in re.finditer(r"main at `([0-9a-f]{7,40})`", sent):
                    if SHA.match(main_sha) and not main_sha.startswith(m.group(1)):
                        fail("%s asserts main at %s as current, but the current record is %s" % (f, m.group(1), main_sha[:7]))
                if re.search(r"\b(current|latest)\b", sent, re.I):
                    for m in re.finditer(r"actions/runs/(\d+)", sent):
                        if run_id and m.group(1) != run_id:
                            fail("%s cites CI run %s as current, but the current record is run %s" % (f, m.group(1), run_id))

    # 8. local Git relationships (when the commit is available)
    def git(*a):
        return subprocess.run(["git", "-C", d] + list(a), capture_output=True, text=True)
    local_git = git("rev-parse", "--git-dir").returncode == 0
    git_checked = False
    if local_git and SHA.match(main_sha):
        if git("cat-file", "-e", main_sha + "^{commit}").returncode != 0:
            print("note: commit %s is not in the local Git history (shallow or no history), so local Git relationships were not checked" % main_sha[:7])
        else:
            git_checked = True
            if git("merge-base", "--is-ancestor", main_sha, "HEAD").returncode != 0:
                fail("the recorded main commit %s is not an ancestor of HEAD" % main_sha)
            else:
                n = git("rev-list", "--count", main_sha + "..HEAD").stdout.strip()
                if n.isdigit() and int(n) > MAX_AHEAD:
                    fail("HEAD is %s commits ahead of the recorded main commit; the verification record is stale (limit %d)" % (n, MAX_AHEAD))
            cnt = git("ls-tree", "-r", "--name-only", main_sha)
            if cnt.returncode == 0:
                actual = len([x for x in cnt.stdout.splitlines() if x])
                if re.fullmatch(r"\d+", rows["Tracked files"].strip()) and int(rows["Tracked files"]) != actual:
                    fail("recorded tracked files %s differ from the %d files at %s" % (rows["Tracked files"], actual, main_sha[:7]))

    # 8b. branch inventory in GOVERNANCE.md: one table, one row per branch, main row equals the recorded main commit
    gov = read(os.path.join(d, "GOVERNANCE.md")) or ""
    inv_secs = [(h, b) for h, b in sections(gov, 2) if h.lower().startswith("branch inventory")]
    inv_names = None
    if len(inv_secs) != 1:
        fail("GOVERNANCE.md must hold exactly one 'Branch inventory' section, found %d" % len(inv_secs))
    else:
        ih, ib = inv_secs[0]
        inv = {}
        for line in ib.splitlines():
            m = re.match(r"^\|\s*`([^`]+)`\s*\|\s*`([0-9a-f]{40})`\s*\|\s*(.*?)\s*\|", line)
            if not m:
                continue
            if m.group(1) in inv:
                fail("the branch inventory lists branch '%s' more than once" % m.group(1))
            inv[m.group(1)] = (m.group(2), m.group(3))
        inv_names = set(inv)
        mc = re.search(r"\b(\d+) branches\b", ib)
        if not mc:
            fail("the branch inventory does not state its branch count ('<n> branches')")
        elif int(mc.group(1)) != len(inv):
            fail("the branch inventory states %s branches but lists %d" % (mc.group(1), len(inv)))
        if "main" not in inv:
            fail("the branch inventory has no row for main")
        elif SHA.match(main_sha) and inv["main"][0] != main_sha:
            fail("the branch inventory records main at %s, but the current record is %s" % (inv["main"][0][:7], main_sha[:7]))
        for b, (sha_, pr) in inv.items():
            if b != "main" and not re.search(r"#\d+", pr):
                fail("the branch inventory row for '%s' names no pull request" % b)
        if not re.search(r"read \d{4}-\d{2}-\d{2}", ih):
            fail("the branch inventory heading does not say when it was read")

    # 9. online mode
    if online:
        def api(name, url):
            if fixtures is not None:
                p = os.path.join(fixtures, name)
                data = read(p)
                if data is None:
                    raise RuntimeError("GitHub API unavailable: no response fixture %s" % name)
                data = json.loads(data)
                if isinstance(data, dict) and "rate limit" in str(data.get("message", "")).lower():
                    raise RuntimeError("GitHub API rate limit reached for %s" % name)
                return data
            req = urllib.request.Request(url, headers={"Accept": "application/vnd.github+json", "User-Agent": "nsal-verify-record"})
            if os.environ.get("GITHUB_TOKEN"):
                req.add_header("Authorization", "Bearer " + os.environ["GITHUB_TOKEN"])
            try:
                with urllib.request.urlopen(req, timeout=20) as r:
                    data = json.loads(r.read().decode())
            except urllib.error.HTTPError as e:
                if e.code in (403, 429):
                    raise RuntimeError("GitHub API rate limit or permission failure (HTTP %d) for %s" % (e.code, name))
                raise RuntimeError("GitHub API error (HTTP %d) for %s" % (e.code, name))
            if isinstance(data, dict) and "rate limit" in str(data.get("message", "")).lower():
                raise RuntimeError("GitHub API rate limit reached for %s" % name)
            return data
        base = "https://api.github.com/repos/" + REPO
        try:
            if not run_id:
                raise RuntimeError("no valid run id recorded, so the run cannot be looked up")
            run = api("run.json", "%s/actions/runs/%s" % (base, run_id))
            for k in ("head_sha", "head_branch", "status", "conclusion", "id", "name"):
                if k not in run:
                    raise ValueError("GitHub run response lacks '%s'" % k)
            repo_name = (run.get("repository") or {}).get("full_name", REPO)
            if repo_name != REPO:
                fail("GitHub says run %s belongs to %s, not %s" % (run_id, repo_name, REPO))
            if str(run["id"]) != run_id:
                fail("GitHub returned run %s, not the recorded run %s" % (run["id"], run_id))
            if run["head_sha"] != main_sha:
                fail("GitHub says run %s ran on %s, not on the recorded commit %s" % (run_id, run["head_sha"], main_sha))
            if run["name"] != WORKFLOW:
                fail("GitHub says run %s belongs to workflow %s, not the required workflow %s" % (run_id, run.get("name"), WORKFLOW))
            if run["head_branch"] != "main":
                fail("GitHub says run %s ran on branch %s, not main" % (run_id, run["head_branch"]))
            if run["status"] != "completed" or run["conclusion"] != "success":
                fail("GitHub says run %s is %s / %s, not completed / success" % (run_id, run["status"], run["conclusion"]))
            jobs = api("jobs.json", "%s/actions/runs/%s/jobs" % (base, run_id))
            if "jobs" not in jobs:
                raise ValueError("GitHub jobs response lacks 'jobs'")
            job = [j for j in jobs["jobs"] if j.get("name") == "check"]
            if not job:
                fail("GitHub lists no job named `check` for run %s" % run_id)
            elif job[0].get("conclusion") != "success":
                fail("GitHub says job `check` of run %s concluded %s" % (run_id, job[0].get("conclusion")))
            cmp_ = api("compare.json", "%s/compare/%s...main" % (base, main_sha))
            if "status" not in cmp_:
                raise ValueError("GitHub compare response lacks 'status'")
            if cmp_["status"] not in ("identical", "ahead"):
                fail("the recorded commit %s is not an ancestor of the live main (compare status %s)" % (main_sha[:7], cmp_["status"]))
            elif cmp_["status"] == "ahead" and int(cmp_.get("ahead_by", 0)) > MAX_AHEAD:
                fail("live main is %s commits ahead of the recorded commit; the verification record is stale (limit %d)" % (cmp_.get("ahead_by"), MAX_AHEAD))
            br = api("branches.json", "%s/branches?per_page=100" % base)
            if not isinstance(br, list):
                raise ValueError("GitHub branches response is not a list")
            live = set(b.get("name") for b in br)
            if inv_names is not None:
                for b in sorted(live - inv_names):
                    fail("the branch inventory omits the live branch '%s'" % b)
                for b in sorted(inv_names - live):
                    fail("the branch inventory lists '%s', which does not exist on GitHub" % b)
        except (ValueError, KeyError, TypeError) as e:
            fail("online verification could not be completed: malformed or incomplete GitHub data (%s)" % e)
        except Exception as e:  # network down, rate limit, missing fixture
            fail("online verification could not be completed: %s" % e)

    if fails:
        return 1
    if online:
        print("ok: verification record %s: offline consistency and live GitHub state (run, job, commit) verified" % main_sha[:7])
    else:
        print("ok: verification record %s: offline consistency only (formats, uniqueness, checksums, CHANGELOG, branch inventory structure%s); live GitHub state was NOT checked%s" % (
            main_sha[:7], ", local Git" if git_checked else "",
            "" if git_checked else "; local Git relationships were NOT checked (no usable history)"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
