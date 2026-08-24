# Project NOMAD for Unraid

This repository packages a community-maintained Unraid launcher for [Project NOMAD](https://www.projectnomad.us/), an offline-first knowledge and education server.

Project NOMAD's Command Center depends on MySQL and Redis and creates additional application containers on the Docker network `project-nomad_default`. Unraid Community Apps templates install one container at a time, so a template pointed directly at the official admin image is incomplete. The launcher in this repository uses the host Docker socket to start the official upstream Compose stack as one Community Apps installation.

This integration is not an official Project NOMAD distribution and Unraid is not an upstream-supported host OS. Project NOMAD and its official images remain maintained by Crosstalk Solutions. Use this repository's issue tracker for Unraid-specific problems.

## What the launcher deploys

- Project NOMAD Command Center (`ghcr.io/crosstalk-solutions/project-nomad`)
- MySQL 8.0
- Redis 7
- Dozzle 10 with actions and shell access disabled
- Project NOMAD's official updater sidecar
- Project NOMAD's official disk collector

The first start creates strong random application and database secrets in `/mnt/user/appdata/project-nomad/.env`. Existing secrets are preserved on later starts. The Compose file is stored beside them so the official updater can manage the Command Center image.

## Security and compatibility

Read these constraints before installing or submitting the app:

- Project NOMAD has no built-in authentication. Keep it on a trusted LAN and do not expose it directly to the internet.
- The launcher, Command Center, updater, and Dozzle use the Docker socket. Docker-socket access is effectively host-level control.
- The disk collector receives a read-only view of the host filesystem, matching the official upstream Compose stack.
- Project NOMAD officially targets x86_64 Debian-based hosts. This Unraid deployment is a community adaptation and should remain marked beta until it has been exercised on supported Unraid releases.
- The default Command Center and Dozzle ports are `8080` and `9999`. Optional apps installed by Project NOMAD use additional ports that may conflict with existing Unraid containers.
- Content selection determines storage needs. A small installation can use tens of gigabytes; full Wikipedia, maps, media, and AI models can consume hundreds of gigabytes or more.

## Install on a test Unraid server

1. Publish this repository and its GHCR image by following the maintainer steps below.
2. In Unraid, open **Docker → Add Container**.
3. Paste the raw URL of `templates/project-nomad.xml` into **Template repositories** or **Template URL**, depending on the Unraid release.
4. Confirm the appdata and content-storage paths. Put large content on a share with enough free space.
5. Set **Public URL** to the LAN URL users will open, such as `http://192.168.1.10:8080`. Leaving it blank uses `http://tower.local:8080`.
6. Apply the template and follow the launcher log. The first image pulls may take several minutes.
7. Open `http://UNRAID-IP:8080`, complete Easy Setup, and install one small optional component as a functional test.

Stopping the `Project-NOMAD` launcher stops the core management stack by default. Optional content/application containers created by the Command Center are not Compose services and may remain present. Remove optional apps from the Command Center before uninstalling this integration.

## Maintainer: publish this repository

1. Run the configuration helper with your GitHub owner and repository name:

   ```bash
   ./scripts/configure-repository.sh hognut unraid-project-nomad
   ```

2. Review all files, then run:

   ```bash
   ./scripts/validate.sh
   ```

3. Create a public GitHub repository, commit these files on `main`, and push them.
4. Let the **Build and publish container** workflow finish.
5. In the GHCR package settings, change the container package visibility to **Public**. Community Apps users must be able to pull it without credentials.
6. Install the raw template on a real Unraid test server and complete the checks in [SUBMISSION_CHECKLIST.md](SUBMISSION_CHECKLIST.md).
7. Submit the public repository URL at [Unraid Community Apps](https://ca.unraid.net/submit/new). Run **Validate** and then **Scan**, correct every reported issue, and submit for review.

The Community Apps metadata repository is licensed under Apache-2.0. Project NOMAD is also Apache-2.0; see [NOTICE](NOTICE) for attribution and adaptation notes. Project NOMAD names and artwork belong to their respective owners.
