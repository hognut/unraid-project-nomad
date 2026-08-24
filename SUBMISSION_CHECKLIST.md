# Submission checklist

## Repository and package

- [ ] `scripts/configure-repository.sh` has replaced every `YOUR_...` placeholder.
- [ ] The repository is public, active, and uses `main` as its default branch.
- [ ] `LICENSE`, `NOTICE`, `ca_profile.xml`, and `templates/project-nomad.xml` are present.
- [ ] `scripts/validate.sh` passes locally and in GitHub Actions.
- [ ] The GHCR launcher package exists and is public.
- [ ] `docker pull ghcr.io/OWNER/REPOSITORY:latest` works without authentication.

## Real Unraid test

- [ ] Test on an x86_64 Unraid system using a non-production content path.
- [ ] The launcher starts without being privileged.
- [ ] The launcher log reports that the management stack started.
- [ ] `nomad_admin`, `nomad_mysql`, `nomad_redis`, `nomad_dozzle`, `nomad_updater`, and `nomad_disk_collector` are running.
- [ ] `http://UNRAID-IP:8080/api/health` succeeds.
- [ ] The Command Center opens and Easy Setup completes.
- [ ] A small optional app/content package installs successfully.
- [ ] The optional child container joins `project-nomad_default`.
- [ ] Stop/start of `Project-NOMAD` preserves the database and configuration.
- [ ] An offline restart succeeds with already-cached images.
- [ ] A backup-and-restore test covers both the appdata and content paths.
- [ ] Uninstall behavior and leftover child containers are documented in the support channel.

## Security and support

- [ ] The listing clearly warns that Project NOMAD has no authentication.
- [ ] The Docker-socket and host-filesystem access are visible in the listing and support docs.
- [ ] The listing remains beta until testing covers the Unraid versions you intend to support.
- [ ] GitHub Issues or a dedicated Unraid forum topic is actively monitored for Unraid-specific support.
- [ ] Upstream Project NOMAD support is not asked to debug this community integration unless a reproduced issue also occurs on an upstream-supported deployment.

## Community Apps submission

- [ ] Open `https://ca.unraid.net/submit/new` and provide the public repository URL.
- [ ] **Validate** passes.
- [ ] **Scan** passes, including the duplicate sweep and image checks.
- [ ] The listing preview has the correct name, icon, summary, project link, support link, category, and template URL.
- [ ] Any moderator questions about Docker-socket access, multi-container orchestration, or unsupported-host status are answered with the architecture and test evidence above.
