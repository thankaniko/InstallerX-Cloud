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
- [ ] Validate CI with JDK 25, compile SDK 37 and build tools >=37.0.0.
- [ ] Resolve GitHub Packages access without exposing credentials.
- [ ] Independent app identity and audit update endpoints and installer behavior.
- [ ] Local signed catalog, digest and signer validation, explicit update opt-in.
- [ ] Add authenticated cloud API and dashboard only after local trust model is tested.
- [ ] Add emulator tests and authorized physical Android 16 / Samsung validation.
- [ ] Automate upstream monitoring, regression checks and evidence-based promotion.

## CI checkpoint
- First CI run [49194861984](https://github.com/thankaniko/InstallerX-Cloud/actions/runs/49194861984), SHA bb0928b364cbf2430698fce189eb03ba75e349a8: checkout and JDK 25 passed; SDK provisioning failed with `sdkmanager: command not found` (exit 127). Gradle and APK checks were skipped.
- Experimental candidate provisions Android SDK explicitly via pinned setup-android v4.0.3, verifies platform and tools before Gradle, and restricts package credentials to the Gradle step. Await successful CI on candidate before promotion. No SDK downgrade or release publication.

## Verification
A successful commit is not a successful build or device test. Record run IDs, commit SHA, failures and next steps; do not publish unverified artifacts.
