---
summary: "Verified the published v0.6.0 skill without installing it and checked rejection of a readable but altered ZIP."
read_when:
  - "You need to reproduce the release trial or distinguish it from a public-head skill installation."
type: "diary"
---

# 2026-12-26 — Trying the published skill (AK 11821)

The release record still said source only. The new offline check failed on that
claim. The GitHub API reported an immutable [v0.6.0 release](https://github.com/tryingET/compass-c/releases/tag/v0.6.0)
at `ea41540`; AK 11737 separately recorded an installation from that public head.
The checks now pin these observations independently. The default branch can move.

I ran the [trial](../docs/project/installation.md#try-v060-without-installing)
outside the checkout with GitHub CLI 2.108.0. The attested ZIP had SHA-256
`de402a6a4f6b0e3c8b296a143b6bbd671c6a97141f500bbb86272d9d80515f6c`.
The rebuilt skill ZIP matched. The extracted helper reported `0.6.0`, pair value
`20.250000000000007` and `not_granted`.

For the negative case I repeated the block in a fresh directory, flipping bit 0
of byte 10 (zero-based, local header timestamp) immediately after download.
Python's `ZipFile.testzip()` still found no corrupt member. The real GitHub
verification exited 1: the new digest was absent from the attestation. There was
no extraction or calculator output. Neither run invoked a sentinel `compass-c`
on `PATH` or created a notebook. This tests the delivery path, not whether using
the skill improves anyone's decisions.
