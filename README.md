# PlannerFlow

A production-ready, enterprise-capable "Action-From-Plan" system that lets individuals and companies convert goals into executable, prioritized, scheduled day-by-day plans, track progress, and get analytics.

![PlannerFlow](https://img.shields.io/badge/PlannerFlow-v1.0.0-emerald)
![TypeScript](https://img.shields.io/badge/TypeScript-5.0-blue)
![React](https://img.shields.io/badge/React-18-61DAFB)
![NestJS](https://img.shields.io/badge/NestJS-10-E0234E)

## Features

- 🎯 **Goal Management** - Create, decompose, and track goals with milestones and tasks
- 📅 **Smart Scheduling** - Auto-schedule tasks based on priority, dependencies, and deadlines
- 👥 **Team Collaboration** - Multi-tenant organizations with RBAC (Admin, Manager, Member)
- 📊 **Analytics Dashboard** - Progress tracking, burndown charts, and velocity metrics
- 📝 **Templates Library** - Pre-built templates for common workflows
- 🔔 **Notifications** - In-app and email reminders for tasks and deadlines
- 🌙 **Dark Mode** - Beautiful UI with light/dark theme support
- 📱 **Responsive Design** - Mobile-first, works on all devices

## Tech Stack

### Frontend
- React 18 + Vite + TypeScript
- Tailwind CSS with custom theme
- React Router v6
- TanStack Query (React Query)
- Zustand for state management
- Framer Motion for animations
- Headless UI components

### Backend
- Node.js + NestJS + TypeScript
- Prisma ORM with PostgreSQL
- JWT Authentication with refresh tokens
- Zod validation
- Node-cron for scheduled jobs

### Infrastructure
- Docker + Docker Compose
- GitHub Actions CI/CD
- PostgreSQL database

## Quick Start

### Prerequisites

- Node.js 18+
- Docker & Docker Compose
- PostgreSQL (or use Docker)

### 1. Clone and Install

```bash
git clone <repository-url>
cd PlannerFlow

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

### 2. Environment Setup

Copy the example environment files:

```bash
# Backend
cp backend/.env.example backend/.env

# Frontend
cp frontend/.env.example frontend/.env
```

### How to use the provided database credentials safely

**⚠️ IMPORTANT: Never commit actual credentials to version control!**

For local development, edit your `backend/.env` file with your database credentials:

```env
# Example for local testing (DO NOT commit these values!)
DB_USER=vxjtgclw_planner
DB_NAME=vxjtgclw_planner
DB_PASSWORD=asEW~8DtkNJ2z07M
DB_HOST=localhost
DB_PORT=5432
DATABASE_URL="postgresql://vxjtgclw_planner:asEW~8DtkNJ2z07M@localhost:5432/vxjtgclw_planner?schema=public"
```

When using Docker Compose, use `db` as the host:
```env
DB_HOST=db
DATABASE_URL="postgresql://vxjtgclw_planner:asEW~8DtkNJ2z07M@db:5432/vxjtgclw_planner?schema=public"
```

### 3. Run with Docker Compose (Recommended)

```bash
# From project root
docker-compose up --build
```

This starts:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- PostgreSQL: localhost:5432

### 4. Run without Docker

#### Start PostgreSQL
Ensure PostgreSQL is running locally with your credentials.

#### Run Database Migrations

```bash
cd backend
npx prisma migrate deploy
npx prisma db seed
```

#### Start Backend

```bash
cd backend
npm run dev
```

#### Start Frontend

```bash
cd frontend
npm run dev
```

## Demo Accounts

After seeding, these accounts are available:

| Email | Password | Role |
|-------|----------|------|
| admin@example.com | DemoPass123! | Admin |
| demo@example.com | DemoPass123! | Member |

## API Documentation

- OpenAPI Spec: `docs/openapi.yaml`
- Postman Collection: `docs/postman_collection.json`
- Swagger UI: http://localhost:8000/api/docs (when running)

### Main Endpoints

```
Authentication:
POST   /api/auth/register
POST   /api/auth/login
POST   /api/auth/refresh
POST   /api/auth/logout
GET    /api/me

Organizations:
POST   /api/organizations
GET    /api/organizations/:id

Goals:
POST   /api/goals
GET    /api/goals
GET    /api/goals/:id
PUT    /api/goals/:id
DELETE /api/goals/:id

Milestones:
POST   /api/goals/:goalId/milestones
GET    /api/milestones/:id
PUT    /api/milestones/:id

Tasks:
GET    /api/tasks
PUT    /api/tasks/:id
POST   /api/tasks/:id/comments

Scheduling:
POST   /api/schedule/auto-suggest

Analytics:
GET    /api/analytics/goal/:id/burndown
```

## Project Structure

```
PlannerFlow/
├── backend/                 # NestJS API
│   ├── src/
│   │   ├── auth/           # Authentication module
│   │   ├── users/          # User management
│   │   ├── organizations/  # Multi-tenant orgs
│   │   ├── goals/          # Goals module
│   │   ├── milestones/     # Milestones module
│   │   ├── tasks/          # Tasks module
│   │   ├── scheduler/      # Auto-scheduling
│   │   ├── analytics/      # Progress & charts
│   │   ├── notifications/  # Email & in-app
│   │   └── prisma/         # Database service
│   ├── prisma/
│   │   ├── schema.prisma   # Database schema
│   │   ├── migrations/     # DB migrations
│   │   └── seed.ts         # Seed data
│   └── test/               # Tests
├── frontend/                # React + Vite app
│   ├── src/
│   │   ├── components/     # UI components
│   │   ├── pages/          # Route pages
│   │   ├── hooks/          # Custom hooks
│   │   ├── store/          # Zustand stores
│   │   ├── api/            # API client
│   │   └── utils/          # Utilities
│   └── public/             # Static assets
├── docs/                    # Documentation
│   ├── openapi.yaml        # API specification
│   └── postman_collection.json
├── design/                  # Design docs
├── examples/                # cURL examples
├── .github/workflows/       # CI/CD
├── docker-compose.yml
└── README.md
```

## Testing

```bash
# Backend tests
cd backend
npm run test          # Unit tests
npm run test:e2e      # Integration tests
npm run test:cov      # Coverage report

# Frontend tests
cd frontend
npm run test
```

## Deployment

### Using Docker

```bash
# Build production images
docker-compose -f docker-compose.prod.yml build

# Push to registry
docker-compose -f docker-compose.prod.yml push
```

### Using Heroku (PaaS)

A `Procfile` is included for Heroku deployment:

```bash
# Deploy backend
cd backend
heroku create plannerflow-api
heroku addons:create heroku-postgresql:hobby-dev
git push heroku main

# Deploy frontend (static hosting recommended)
cd frontend
npm run build
# Deploy dist/ to Netlify, Vercel, or similar
```

### Environment Variables (Production)

See `.env.example` files for all required variables. Key production settings:

```env
NODE_ENV=production
JWT_SECRET=<strong-random-secret>
DATABASE_URL=<production-db-url>
CORS_ORIGINS=https://your-frontend-domain.com
```

## Development

### Database Migrations

```bash
cd backend

# Create a new migration
npx prisma migrate dev --name <migration-name>

# Apply migrations
npx prisma migrate deploy

# Reset database (development only!)
npx prisma migrate reset

# Open Prisma Studio
npx prisma studio
```

### Code Style

```bash
# Lint
npm run lint

# Format
npm run format
```

## Architecture

### Auto-Scheduling Algorithm

The greedy scheduler works as follows:

1. **Sort tasks** by priority (descending), due date (ascending), and estimated time
2. **Check dependencies** - only schedule tasks whose dependencies are complete
3. **Fill daily slots** based on configured working hours per day
4. **Respect constraints** - due dates, recurring rules, and target goal date
5. **Output schedule** - array of { date, tasks[] } with time allocations

### Multi-Tenancy

- Organizations are the top-level tenant
- Users can belong to multiple organizations
- RBAC roles: Admin, Manager, Member
- All data is scoped to organizations

### Authentication Flow

1. User registers/logs in → receives access token + refresh token
2. Access token (15min expiry) in Authorization header
3. Refresh token (7 days) in HTTP-only cookie
4. Token refresh endpoint for seamless re-authentication

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

MIT License - see [LICENSE](LICENSE) for details.

## Support

- 📧 Email: support@plannerflow.io
- 📖 Docs: https://docs.plannerflow.io
- 💬 Discord: https://discord.gg/plannerflow

