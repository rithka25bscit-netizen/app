# Phase 21 — Backend Integration: Mealiva

**Application Name:** Mealiva  
**Backend Server:** [backend/server.py](backend/server.py)  
**Database Schema:** [database/schema.sql](database/schema.sql)  
**Frontend Client:** [Source-Code/lib/services/backend_client.dart](Source-Code/lib/services/backend_client.dart)

---

## 1. Architecture Overview

Phase 21 connects the Mealiva Flutter frontend (`Common-Template/Source-Code/`) with a lightweight REST backend ([backend/server.py](backend/server.py)) backed by the Phase 11 SQLite database ([database/schema.sql](database/schema.sql)).

- **Offline-First Resilience:** Local `shared_preferences` services continue working offline, while `BackendClient` syncs with `http://127.0.0.1:8081` when the backend server is running.
- **Endpoints Implemented:**
  - `GET /health` — verifies backend and SQLite database readiness.
  - `POST /auth/register` — persists new users into the `users` table.
  - `GET /meals` — queries `Available` meal listings from `meal_listings`.
  - `POST /meals` — inserts new meal listings into `meal_listings`.

---

## 2. Running the Backend Server

```powershell
python Common-Template\backend\server.py
```

The server initializes `Common-Template/backend/mealiva.db` from `Common-Template/database/schema.sql` and listens on `http://127.0.0.1:8081`.
