# Scripts and tests

Run the local unit suite with `make test`. Deployment and audio tests replace
external commands with temporary fixtures. The focused checks in `tests/`
exercise Nix modules, generated activation scripts and host configuration.

| Script | Associated test |
| --- | --- |
| `audio-back`, `audio-desktop`, `audio-remote` | `tests/test_operational_scripts.py` |
| `deploy.sh`, `deploy-linux.sh` | `tests/test_operational_scripts.py` |
| `collect-release-artifacts.sh` | `tests/test_release_pipeline.py`, `tests/test_ci_secret_handling.py` |
| `publish-release.sh`, `release_version.py` | `tests/test_release_pipeline.py` |
| `render-host-tree.py` | `tests/test_host_tree.py` |
| `setup-ci-ssh.sh` | `tests/test_ci_secret_handling.py` |
| `sync-amgmt.sh` | `tests/check-motherbase-switch.py` |
