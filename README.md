# Vultr Marketplace Automation 🚀

A robust Bash automation tool designed for the Vultr Marketplace. This script automates the provisioning and configuration of popular applications like **Docker** and **Nginx** on Linux servers.

## 📋 Features

* ** automated Installation:** Streamlines `apt-get` install processes.
* **🛡️ Safety First:** Enforces `root` user execution to prevent permission errors.
* **🔄 Idempotency:** Uses lock files (`install.lock`) to prevent accidental re-runs on configured servers.
* **⚙️ Flag Parsing:** User-friendly CLI with flags for version (`-v`), app selection (`-a`), and help (`-h`).
* **📝 Logging:** Tracks all activities and IP retrieval in `setup.log`.

## 🚀 Usage

Make the script executable:
```bash
chmod +x vultr_test.sh
Run the installer with the application flag:

Bash

sudo ./vultr_test.sh -a Docker
Supported Apps: Docker, Nginx

🛠️ Technical Highlights
Input Sanitization: Maps user inputs (e.g., "Docker") to system package names (docker.io).

Error Handling: verifies exit codes ($?) to ensure successful installation before locking the configuration.

Dynamic Configuration: Automatically detects the server's public IP using curl.

