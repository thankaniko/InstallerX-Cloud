# InstallerX Cloud roadmap

## Principles
- Complement upstream; preserve its attribution and GPL-3.0. Propose generally useful fixes upstream with evidence.
- Keep upstream native install abstractions, signature checks and network-off boundary. Cloud opt-in only; local permissions and user-approved policies remain authoritative.
- No unrestricted remote shell, remote installation command endpoint, secrets in source, or bypass of Android authorization.
- main: validated baseline; beta: integration; experimental: feature work. Promote by reviewed PR after verified checks. No force pushes.
- No public APK releases until an independent package ID, persistent signing key, security checks and real-device tests are verified.

## Checkpoint 0
- [x] Fork created from upstream main caccb787c1a4189da3f917eb990fb949305e3899.
- [x] Public attribution and development status documented.
- [x] Isolate inherited publishing and build workflows.
- [x] Create beta and experimental.
- [x] Validate CI with JDK 25, compile SDK 37 and build tools >=37.0.0.
- [x] Avoid GitHub Packages credentials in fork CI through pinned source composite build (normal local package resolution retained).
- [ ] Independent app identity and audit update endpoints and installer behavior.
- [ ] Local signed catalog, digest and signer validation, explicit update opt-in.
- [ ] Add authenticated cloud API and dashboard only after local trust model is tested.
- [ ] Add emulator tests and authorized physical Android 16 / Samsung validation.
- [ ] Automate upstream monitoring, regression checks and evidence-based promotion.

## CI checkpoint
- First CI run [49194861984](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49194861984), SHA bb0928b364cbf2430698fce189eb03ba75e349a8: checkout and JDK 25 passed; SDK provisioning failed with `sdkmanager: command not found` (exit 127). Gradle and APK checks were skipped.
- Experimental candidate provisions Android SDK explicitly via pinned setup-android v4.0.3, verifies platform and tools before Gradle, and restricts package credentials to the Gradle step. Await successful CI on candidate before promotion. No SDK downgrade or release publication.

- Second CI run [49196813876](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49196813876/job/151344647137), SHA b44e0c74cd7e4692838e83536cc361df0994c028: sdkmanager was available, but the package `platforms;android-37` was not found. No Gradle checks ran. The [runner image inventory](https://github.com/actions/runner-images/blob/ubuntu26/20261129.15/images/ubuntu/Ubuntu2604-Readme.md) lists `android-37.0` and Build Tools 37.0.0. Upstream [CI 48998487039](https://github.com/wxxsfxyzm/InstallerX-Revived/actions/runs/48998487039) successfully compiled on Ubuntu 26.04 (upstream uses SDK 37.2 in that revision). Experimental candidate pins the runner OS, checks preinstalled SDK, provisions only if needed using correct package ID, and validates the exact platform and signing tools. Await CI; no downgrade or release.

- Third CI [49197109745](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49197109745/job/151345622348), SHA 9997da58215e2578cb92797c7bf4b53e8c173690: JDK 25, SDK 37.0, Build Tools 37.0.0 and Gradle build-plugins passed. Dependency resolution failed for nine Miuix Android modules at 0.9.4-9d4b9c85-SNAPSHOT. No HTTP status proves a permissions error; artifact availability and access are both possible. Exact [public source commit](https://github.com/compose-miuix-ui/miuix/commit/9d4b9c85c18707c7da12cf8c497ea57955fcf81e) verified, with matching AGP 9.5.1, Kotlin 2.4.21, Gradle 9.9.1 and SDK 37.0. Candidate uses opt-in Gradle composite substitution for CI, pinned source checkout outside the app tree, no package token, no publishing and no dependency version downgrade. Normal local package resolution remains available. Composite variant selection and tests remain unverified until CI completes.

## Verified baseline and security checkpoint
- Experimental [CI 49201190830](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49201190830), PR #1 [CI 49202523493](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49202523493), beta [CI 49203902781](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49203902781), PR #2 [CI 49205366893](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49205366893) and main [CI 49207298010](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49207298010) passed. Main baseline c7ff00b7f2726adef0f56575da76b2dee51f5932; no releases published.
- Active branch rulesets verified: main 29448988, beta 29448967, experimental 29448947. All reject deletions/non-fast-forward pushes with empty bypass lists; main and beta require merge PRs and GitHub Actions validate checks (strict up-to-date policy).
- Separate automatic dependency submission [49207296751](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49207296751) failed on Maven Central HTTP 429; not a successful dependency inventory. No downgrade or disabled controls.
- Next candidate: default independent application ID; forbid the upstream release ID even via APP_ID override; verify actual APK package ID without override in CI; apply inherited update policy before cached metadata and download. Fork updater remains disabled until its own signed, consent-based update path is implemented. Candidate checks pending.
- Physical smoke and local Shizuku installation success were reported by the maintainer for the first debug build; full device test matrix and release signing remain pending. Do not publish personal logs or backups.

## Persistent signing checkpoint
- Experimental CI [49208496277](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49208496277) passed on attempt 2 (first attempt failed with Maven Central HTTP 429); actual default package ID verified in APK. [PR #3 CI](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49210667515) passed and was merged into beta at db8727a7ba91a6ba0e4d5ae89a24f184947505cd; beta post-merge CI still requires confirmation.
- Ephemeral debug APK certificates differed between CI runs, causing Android to reject in-place updates. The maintainer created an independent RSA-4096 PKCS#12 key and reported four secrets provisioned in the protected apk-signing environment, main-only with required reviewer. Public expected certificate SHA-256: c87403cc1aa05f575ad952a636f43bbcd6bc368aafc438b859a3fe88b7517d2e. No private signing material in source.
- Candidate protected workflow: build and validate an unsigned non-debuggable Preview APK without signing credentials; then, only on manual protected-main dispatch and environment approval, sign the exact same-run artifact in a separate runner without repository checkout or Gradle. Fail closed on missing secrets, mismatched package, debug flag, signature or certificate. No release or tag publication. PR and experimental push validate unsigned preparation only.
- Persistent signing is not yet verified end to end. After a verified signed artifact is available, back up and migrate once from the old debug installation, restore supported data and test subsequent same-certificate updates. Preserve an encrypted offline key backup. Never distribute debug APKs as updates to permanent builds.

## Verification
A successful commit is not a successful build or device test. Record run IDs, commit SHA, failures and next steps; do not publish unverified artifacts.

- Main PR #4 merged at b3cc23e7728f37ad59d6406f3a8084bdb72f8259; post-merge CI 49230335650 and dependency submission 49230335067 passed. Experimental unsigned preparation 49213004599 attempt 2 passed. Subsequent v3 verification edit 829b369b5e6ad4bbe9156c42c81945ba385ae87d corrupted YAML through duplicated trailing blocks and truncated shell quotes; workflow 49248660957 failed before jobs started. Restore the previously validated workflow and insert exactly one anchored v3 check alongside v2. Candidate CI and real signing remain pending.

- Protected signing workflow restored at `43fb3e1aa71255d128443682027be3e190b76e44`; run [49258052574](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49258052574) failed before app compilation with explicit Maven Central HTTP 429 resolving Kotlin 2.4.21. Signing job skipped; no credentials accessed. Candidate adds shared bounded retry helper (maximum 3 attempts; 45/90 second delays; only when logs contain Maven Central URL and explicit 429; preserve exit status otherwise). Local mocked shell tests: transient success after 3 attempts, deterministic failure exit 17 after 1, persistent 429 exit 23 after 3, unrelated 429 exit 19 after 1. `bash -n` passed. No mirror or version change, no signature-policy change. Both workflows trigger for the helper change. Reconcile main merge ancestry while preserving experimental tree and changes. Real CI pending.
