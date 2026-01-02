# Docker & PostgreSQL Setup Documentation

This document details the step-by-step process used to set up the PostgreSQL environment using Docker for the TechCorp Training project. The goal was to provide a "one-click" database setup that automatically includes all the required schema and test data.

## 1. The Strategy
Instead of requiring every user to manually install PostgreSQL and potential GUI tools, we used **Docker Compose**. This allows us to define the database version, configuration, and initialization scripts in a single file (`docker-compose.yaml`).

## 2. The Configuration (`docker-compose.yaml`)
We created a `docker-compose.yaml` file in the root directory. Here is the breakdown of the configuration:

```yaml
version: '3.8'

services:
  postgres-training:
    image: postgres:13
    # ... configuration details
```

### Key Components:
*   **Image**: We selected `postgres:13` to ensure a stable and consistent environment for all users.
*   **Environment Variables**:
    *   `POSTGRES_USER`: Sets the default username (`user`).
    *   `POSTGRES_PASSWORD`: Sets the default password (`password`).
    *   `POSTGRES_DB`: Creates the default database (`training_db`).
*   **Ports**: Mapped `5432:5432` so the database is accessible from your local machine (e.g., via DBeaver or Power BI) exactly as if it were installed locally.

## 3. Auto-Initialization (The "Magic" Step)
The most critical part of this setup is automating the data loading. We achieved this using **Docker Volumes**.

```yaml
    volumes:
      - ./dataset/setup.sql:/docker-entrypoint-initdb.d/setup.sql
```

### How it works:
1.  The official PostgreSQL Docker image checks the `/docker-entrypoint-initdb.d/` directory inside the container upon the **first startup**.
2.  We mounted our local `./dataset/setup.sql` file (which contains all the `CREATE TABLE` and `INSERT` statements) into that specific directory.
3.  Docker executes any `.sql` files found there automatically.
4.  **Result**: When the container starts, the database is already fully populated with the TechCorp data. No manual script running is required.

## 4. Execution Flow
To perform this setup, the following steps are executed by the user:

1.  **Open Terminal**: Navigate to the project folder.
2.  **Run Command**: `docker-compose up -d`
    *   `up`: Starts the services defined in the config.
    *   `-d`: Detached mode (runs in the background).
3.  **Verification**:
    *   Run `docker ps` to see the running container.
    *   Run `docker-compose logs` to confirm the database system is ready and the SQL script was applied.

## 5. Summary
By combining Docker Compose with the entrypoint initialization feature, we eliminated environment inconsistencies and reduced the setup time from ~20 minutes (manual install) to ~30 seconds (docker command).
