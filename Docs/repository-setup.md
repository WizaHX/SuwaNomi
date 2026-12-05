# Repository setup

Project directory: `/home/user/CodeProjects/SuwaNomi`.
Project repository: [WizaHX/SuwaNomi](https://github.com/WizaHX/SuwaNomi).

## Layout and history

- One top-level Git repository contains `Docs/`, project files, `suwa-server/`, and `suwa-webUI/`.
- `Docs/` contains project notes and current progress.
- `suwa-server/` contains Suwayomi-Server imported as a Git subtree with original upstream history preserved.
- `suwa-webUI/` contains Suwayomi-WebUI as a subtree with upstream history preserved.
- Commit project, server and client changes in the top-level repository. No submodule initialization is needed.

## Remotes and upstream updates

- `origin`: `https://github.com/WizaHX/SuwaNomi.git`
- `upstream`: `https://github.com/Suwayomi/Suwayomi-Server.git`
- `upstream-webui`: `https://github.com/Suwayomi/Suwayomi-WebUI.git`

After cloning on another machine, add the upstream remotes once:

```sh
git remote add upstream https://github.com/Suwayomi/Suwayomi-Server.git
git remote add upstream-webui https://github.com/Suwayomi/Suwayomi-WebUI.git
```

Use stable release tags for both subtrees; do not pull `master` into this project. Current source baselines:

- Server: `v2.4.2373` (`9f8cc818b`).
- WebUI: `v20260929.01` (`41443eaba`, revision `r3518`).

For a future stable update, from the project root with a clean working tree:

```sh
git subtree pull --prefix=suwa-server upstream <new-server-stable-tag>
git subtree pull --prefix=suwa-webUI upstream-webui <new-webui-stable-tag>
```

Choose compatible tags from the [server releases](https://github.com/Suwayomi/Suwayomi-Server/releases) and [WebUI releases](https://github.com/Suwayomi/Suwayomi-WebUI/releases). Compare the resulting source trees with those tags: previous preview ancestry remains in Git history, but must not return to the working source. Pulling an older tag alone does not remove newer code.

Update the upstream version and revision in `suwa-server/buildSrc/src/main/kotlin/Constants.kt`, and the WebUI baseline revision in `docker/build-artifacts.sh`. About reports the upstream stable version and identifies the SuwaNomi build by its Git commit in the server name; update checks compare the upstream stable version. The bundled WebUI revision combines its stable baseline with our build commit.

When updating upstream, also check the corresponding upstream Docker image and update the runtime digest in `Dockerfile`. Verify both AMD64 and ARM64 image configurations and carry over changed environment/startup settings: subtree pulls do not update this pin.

Resolve any merge conflicts, then build and test using GitHub Actions.

## Working state and agent instructions

See [progress and next steps](progress.md) for the latest inspected branch, baseline, validation, and authentication status. Check current Git status and remote state before assuming a push is needed or complete.

Read the root [AGENTS.md](../AGENTS.md) and any applicable directory-specific instructions before making changes.
