# Cache write-permission measurement (ESORICS p3, round 11, controlled repo)
Private measurement repo. Synthetic canary data only; no secrets; no untrusted code is executed.
Each workflow runs under one GitHub event type and attempts a normal `actions/cache` save.
Whether GitHub persists the entry (visible in the Actions cache list) measures whether a job on
that event type may write the default-branch cache (GitHub's read-only-cache rule, "R3").
This observes GitHub's enforcement through documented interfaces; it does NOT attempt to bypass it.
outsider change
second 1798292107
third 1798292313
fourth 1798292472
fifth 1798292582
