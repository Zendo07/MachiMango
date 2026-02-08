# Quick Start Guide

## First Time Setup (5 minutes)

### Step 1: Install Dependencies
```bash
npm install
```

### Step 2: Start Database
```bash
docker-compose up -d
```
Wait 10 seconds for PostgreSQL to initialize.

### Step 3: Setup Environment Files

**Backend** (`apps/api/.env`):
```bash
cp apps/api/.env.example apps/api/.env
```

The default `.env` already has correct values for local development:
```env
DATABASE_URL="postgresql://machimango:machimango123@localhost:5432/machimango?schema=public"
JWT_SECRET="your-super-secret-jwt-key-change-this"
NODE_ENV="development"
PORT=3001
FRONTEND_URL="http://localhost:3000"
```

**Frontend** (`apps/web/.env.local`):
```bash
cp apps/web/.env.example apps/web/.env.local
```

### Step 4: Initialize Database
```bash
npm run db:generate
npm run db:migrate
```

### Step 5: Start Development
```bash
npm run dev
```

**✅ Done!** Your application is now running:
- Frontend: http://localhost:3000
- Backend API: http://localhost:3001
- API Docs: http://localhost:3001/api/docs
- Database UI: `npm run db:studio` (optional)

## Daily Development

Just run:
```bash
npm run dev
```

## Common Issues

### Port Already in Use
```bash
# Kill process on port 3000 (frontend)
npx kill-port 3000

# Kill process on port 3001 (backend)
npx kill-port 3001
```

### Database Connection Error
```bash
# Restart PostgreSQL
docker-compose restart

# Check if it's running
docker-compose ps
```

### Reset Everything
```bash
# Stop and remove database
docker-compose down -v

# Start fresh
docker-compose up -d
npm run db:generate
npm run db:migrate
```

## Next Steps

1. **Create your first user** via API or Prisma Studio
2. **Explore the API docs** at http://localhost:3001/api/docs
3. **Check the main README** for detailed architecture info
