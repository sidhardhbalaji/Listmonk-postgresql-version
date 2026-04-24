# listmonk - Self-Hosted Mailing List Manager

> **Made with ❤️ by [Sidhardh Balaji](https://github.com/sidhardhbalaji)**
> 
> [![Instagram](https://img.shields.io/badge/Instagram-%23E4405F.svg?style=for-the-badge&logo=Instagram&logoColor=white)](https://www.instagram.com/sidhardhsays/) [![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=LinkedIn&logoColor=white)](https://www.linkedin.com/in/sidhardh-balaji/)

[![listmonk-logo](https://user-images.githubusercontent.com/547147/231084896-835dba66-2dfe-497c-ba0f-787564c0819e.png)](https://listmonk.app)

listmonk is a standalone, self-hosted newsletter and mailing list manager. It is fast, feature-rich, and packed into a single binary. It uses a PostgreSQL database as its data store.

---

## 🚀 Quick Start

###  macOS Setup (Easiest)
This repository includes a custom script to automate the startup process on Mac using [Postgres.app](https://postgresapp.com/).

1. **Install Dependencies**:
   - Install **[Postgres.app](https://postgresapp.com/)**.
2. **Configure**:
   - Copy the sample config: `cp config.toml.sample config.toml`
   - Open `config.toml` and ensure the database credentials match your Postgres setup.
3. **Launch**:
   - Run the startup script:
     ```bash
     chmod +x start_listmonk.sh
     ./start_listmonk.sh
     ```
   - Visit `http://localhost:9000` in your browser.

---

### 🪟 Windows Setup
The most reliable way to run listmonk on Windows is via **Docker Desktop**.

1. **Install Dependencies**:
   - Install **[Docker Desktop](https://www.docker.com/products/docker-desktop/)**.
2. **Launch with Docker**:
   - Open PowerShell or Command Prompt in this directory.
   - Run:
     ```bash
     docker compose up -d
     ```
3. **First Time Setup**:
   - If this is your first time, run the installation command:
     ```bash
     docker exec -it listmonk_app ./listmonk --install
     ```
   - Visit `http://localhost:9000`.

*Alternatively, you can download the Windows binary from the [releases page](https://github.com/knadh/listmonk/releases), setup a local PostgreSQL instance, and run `listmonk.exe` manually.*

---

### 🐳 Docker (Generic)
For any system with Docker installed:
```bash
docker compose up -d
```
Visit `http://localhost:9000`. Refer to the `docker-compose.yml` for environment variable configurations.

---

## ⚙️ Configuration
The primary configuration file is `config.toml`. 
- **Database**: Configure your Postgres host, port, user, and password under the `[db]` section.
- **Port**: Change the web server address under `[app]`.

---

## 🛠 Developers
listmonk is free and open source software licensed under AGPLv3. The backend is written in Go and the frontend is Vue with Buefy for UI.

## 📄 License
listmonk is licensed under the AGPL v3 license. Original project by [knadh/listmonk](https://github.com/knadh/listmonk).
