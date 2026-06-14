# Health Tracker Pro

A full‑stack health management app built with **Flutter** and **FastAPI**.  
Track medications, injections, weight, symptoms, and share reports with your doctor.

---

## ✨ Features

- **Multi‑user auth** — JWT login/register with biometric support  
- **Dashboard** — real‑time stats + weight trend chart  
- **Medications** — CRUD with search and reminder setup  
- **Injections** — log, filter by date, schedule reminders  
- **Weight tracking** — chart with goal line and touch tooltip  
- **Symptoms** — record severity, filter by date  
- **Profile** — avatar upload, medical info (blood type, allergies)  
- **Settings** — dark/light theme, EN/FA language, weight unit  
- **Weekly report** — summary cards + recent activity  
- **Calendar** — injection timeline  
- **Backup** — export all data  
- **PDF export** — health summary report  
- **Onboarding** — welcome screens  
- **Glass morphism UI** — modern, clean design  
- **Clean Architecture** — BLoC, Repository pattern, Dependency Injection  

---

## 🧱 Tech Stack

| Frontend | Backend | Storage |
|----------|---------|---------|
| Flutter 3.44 | FastAPI (Python) | SQLite |
| BLoC (5 modules) | JWT auth | Hive (local) |
| Provider | SQLAlchemy | Firebase (mobile) |
| Dio | CORS | |
| fl_chart | | |
| go_router | | |
| local_auth | | |

---

## 🚀 Getting Started

### 1. Backend

```bash
cd health-backend
pip install fastapi uvicorn python-jose[cryptography]
python main.py