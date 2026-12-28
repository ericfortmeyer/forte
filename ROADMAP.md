# Roadmap

This roadmap outlines planned features, with a focus on thoughtful design and adherence to the Filesystem Hierarchy Standard (FHS).

---

## 0.4.0: Distribution & Reach

### 0.4.0 Features

- **APT/Deb Packaging** – Install forte via standard Linux package managers
- **Binary Server Deployments** – Deploy Go binaries, compiled executables, and system services
- **FHS-Compliant Deployment Queue** – Move the deployment source location from /var/spool/forte/queue to /var/spool/forte/queue, providing a dedicated, persistent spool directory for queued deployment artifacts.
- **Signed Batch Verification** – Require signed batch archives, with atomic completion, replay protection, and verification before extraction
- **Public Key Registration** – Add a subcommand that installs trusted public keys after fingerprint verification, with support for key rotation

**0.4.0 Why This Matters**
Package managers are the standard distribution mechanism for production tools. Binary support expands forte beyond web apps to system utilities. Signed batch verification and key registration let forte authenticate artifacts before deploying them, which matters more as it moves into system-level use.

### 0.4.0 Why This Matters

Package managers are the standard distribution mechanism for production tools. Binary support expands `forte` beyond web apps to system utilities. The dedicated queue aligns deployment storage with the Filesystem Hierarchy Standard and avoids using the general-purpose temporary directory.

---

## 0.5.0: Security & Trust

### 0.5.0 Features

- **Signed Batch Verification** – Require signed batch archives, with atomic completion, replay protection, and verification before extraction.
- **Public Key Registration** – Add a subcommand to install trusted public keys after fingerprint verification, with support for key rotation.

### 0.5.0 Why This Matters

As `forte` expands into system-level deployments, it needs a reliable way to establish artifact authenticity before deployment. Signed batch verification and trusted key management help protect the deployment process from tampered or replayed artifacts

---

## 0.6.0: Deployment Readiness

### 0.6.0 Features

- **Disk Space Check** – Verify that available space can accommodate the deployment and required staging data.
- **Release Storage Check** – Verify that the release and staging directories are available and have sufficient space for the configured retention policy.
- **Readiness Report** – Report all detected blockers and warnings before deployment begins.

---

## Post-1.0.0: Deferred Features

The following features are deferred until broader adoption and operator feedback:

- **Dry Run** – Safety through reliability, not simulation.
- **Mapping Flexibility** – Allow operators to customize destination paths
- **Permissions Sync** – Re-apply file permissions/ownership on redeploy
- **Cleanup & Archival** – Automated cleanup of old deployments and version history

### Planned: Improve mapping flexibility

- ~~Support custom source directories (non-/var/spool/forte/queue)~~
- Support custom destination paths (e.g., /etc/php/X.X/fpm)
- Use case: applications with deeply nested config hierarchies

---

## Why is dry run deferred?

The goal is safety through reliability, not simulation. 0.3.0 focuses on bulletproof deployment and clear feedback rather than preview modes. Once real users report specific pain points, feature requests will be weighted against the core philosophy.

---

## Current Status

**Version:** 0.3.0
**Support:** Static sites, CGI-based, and runtime dependent deployments (e.g., PHP)

- Java
- NodeJS
- PHP
- Python
- Ruby (Rake)

| Source | Destination |
| -------- | ------------- |
| `/var/spool/forte/queue/<appname>` | `/srv/<appname>` |
| `/var/spool/forte/queue/<appname>-config` | `/etc/<appname>` |
| `/var/spool/forte/queue/<appname>-assets` | `/srv/assets/<appname>/` |

---

## How to Contribute

- Feedback is welcome
- Please submit a pull request. See [CONTRIBUTING.md](./CONTRIBUTING.md)
