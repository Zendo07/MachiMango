#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "🥭 Machi Mango Setup Script"
echo "================================"
echo ""

# Check Node.js version
echo -e "${YELLOW}Checking Node.js version...${NC}"
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
    echo -e "${RED}❌ Node.js version 20 or higher is required${NC}"
    echo "Current version: $(node -v)"
    exit 1
fi
echo -e "${GREEN}✅ Node.js version OK: $(node -v)${NC}"
echo ""

# Check Docker
echo -e "${YELLOW}Checking Docker...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker is not installed${NC}"
    echo "Please install Docker from https://docs.docker.com/get-docker/"
    exit 1
fi
echo -e "${GREEN}✅ Docker is installed${NC}"
echo ""

# Install dependencies
echo -e "${YELLOW}Installing dependencies...${NC}"
npm install
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Dependencies installed${NC}"
else
    echo -e "${RED}❌ Failed to install dependencies${NC}"
    exit 1
fi
echo ""

# Setup environment files
echo -e "${YELLOW}Setting up environment files...${NC}"

# Backend .env
if [ ! -f "apps/api/.env" ]; then
    cp apps/api/.env.example apps/api/.env
    echo -e "${GREEN}✅ Created apps/api/.env${NC}"
else
    echo -e "${YELLOW}⚠️  apps/api/.env already exists, skipping${NC}"
fi

# Frontend .env.local
if [ ! -f "apps/web/.env.local" ]; then
    cp apps/web/.env.example apps/web/.env.local
    echo -e "${GREEN}✅ Created apps/web/.env.local${NC}"
else
    echo -e "${YELLOW}⚠️  apps/web/.env.local already exists, skipping${NC}"
fi
echo ""

# Start PostgreSQL
echo -e "${YELLOW}Starting PostgreSQL with Docker...${NC}"
docker-compose up -d
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ PostgreSQL started${NC}"
    echo -e "${YELLOW}Waiting 10 seconds for database to initialize...${NC}"
    sleep 10
else
    echo -e "${RED}❌ Failed to start PostgreSQL${NC}"
    exit 1
fi
echo ""

# Generate Prisma client and run migrations
echo -e "${YELLOW}Setting up database...${NC}"
npm run db:generate
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Prisma client generated${NC}"
else
    echo -e "${RED}❌ Failed to generate Prisma client${NC}"
    exit 1
fi

npm run db:migrate
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Database migrations completed${NC}"
else
    echo -e "${RED}❌ Failed to run migrations${NC}"
    exit 1
fi
echo ""

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}🎉 Setup completed successfully!${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo "To start the development servers, run:"
echo -e "${YELLOW}npm run dev${NC}"
echo ""
echo "Your application will be available at:"
echo "  - Frontend:  http://localhost:3000"
echo "  - Backend:   http://localhost:3001"
echo "  - API Docs:  http://localhost:3001/api/docs"
echo ""
echo "To open Prisma Studio (database GUI), run:"
echo -e "${YELLOW}npm run db:studio${NC}"
echo ""
