# Shared Pantry & Expiration Tracker

A full-stack household inventory and meal-matching web application that helps roommates and families track grocery expiration dates, reduce food waste, and prioritize recipes using ingredients that expire soon.

## Core Features

- **Shared Household Inventory:** Create or join a household via invite code so all members view and update one synchronized pantry.
- **Expiration Grouping & FIFO Deduction:** Categorize items into **Expired**, **Expiring Soon (≤ 3 days)**, and **Fresh**, automatically deducting from the oldest batch first when items are used.
- **Expiration-Weighted Recipe Matcher:** Rank saved recipes by available ingredient match percentage, weighted toward ingredients expiring within 3 days.
- **One-Click Inventory Updates:** Mark a recipe as cooked to subtract required ingredient quantities from the shared pantry in a single transaction.

## Planned Tech Stack

- **Backend:** Node.js (Express) / Java (Spring Boot) / Python (FastAPI) *(update once locked)*
- **Database:** PostgreSQL
- **Frontend:** React (Vite), Tailwind CSS
- **DevOps & Deployment:** Docker, Docker Compose, GitHub Actions, Render / Fly.io

## Development Roadmap

- [ ] **Phase 1 — Backend & Database:** Normalized PostgreSQL schema, JWT authentication, household invite flow, expiration-weighted recipe matching queries, and integration tests.
- [ ] **Phase 2 — Frontend & Integration:** Responsive pantry dashboard, freshness status filters, recipe matcher view, and full REST API integration.
- [ ] **Phase 3 — DevOps & Deployment:** Multi-stage Dockerfiles, `docker-compose.yml` local orchestration, GitHub Actions CI test pipeline, and live cloud deployment.

## Local Setup (In Progress)

1. Clone the repository:
   ```bash
   git clone [https://github.com/](https://github.com/)<your-username>/pantry-tracker.git
   cd pantry-tracker
