# Machi Mango Inventory and Ordering System

A modern, full-stack inventory and ordering system built with Next.js, NestJS, TypeScript, and PostgreSQL.

## 🏗️ Architecture

### Three-Tier Architecture

1. **Presentation Layer** - Next.js 14 (App Router) with TypeScript, Tailwind CSS
2. **Application Logic Layer** - NestJS with TypeScript
3. **Data Layer** - PostgreSQL with Prisma ORM

### Key Features

- **Role-Based Access Control (RBAC)**
  - Admin Portal - Full system access
  - Manager Portal - Inventory & financial management
  - Crew Portal - View-only transaction processing

- **Core Modules**
  - Authentication & RBAC
  - Inventory & Menu Management
  - Ordering/Restock Module
  - Sales & Discount Module (PWD/Senior Citizen)
  - Reporting & Analytics

## 📁 Project Structure

```
MachiMango/
├── apps/
│   ├── web/                    # Next.js Frontend
│   │   ├── src/
│   │   │   ├── app/           # App Router pages
│   │   │   ├── components/    # React components
│   │   │   ├── lib/           # Utilities & API client
│   │   │   ├── hooks/         # Custom React hooks
│   │   │   ├── styles/        # Global styles
│   │   │   └── types/         # TypeScript types
│   │   ├── public/            # Static assets
│   │   └── package.json
│   │
│   └── api/                    # NestJS Backend
│       ├── src/
│       │   ├── modules/       # Feature modules
│       │   │   ├── auth/      # Authentication
│       │   │   ├── users/     # User management
│       │   │   ├── inventory/ # Inventory management
│       │   │   ├── menu/      # Menu management
│       │   │   ├── orders/    # Order processing
│       │   │   ├── restock/   # Restock orders
│       │   │   └── reports/   # Analytics
│       │   ├── common/        # Shared utilities
│       │   └── config/        # Configuration
│       ├── prisma/            # Database schema
│       └── package.json
│
├── packages/
│   ├── types/                 # Shared TypeScript types
│   └── shared/                # Shared utilities
│
├── docker-compose.yml         # PostgreSQL setup
├── package.json               # Root workspace config
└── turbo.json                 # Monorepo build config
```

## 🚀 Getting Started

### Prerequisites

- Node.js >= 20.0.0
- npm >= 10.0.0
- Docker & Docker Compose (for PostgreSQL)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd MachiMango
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start PostgreSQL database**
   ```bash
   docker-compose up -d
   ```

4. **Set up environment variables**

   Backend (`apps/api/.env`):
   ```bash
   cp apps/api/.env.example apps/api/.env
   ```
   
   Update the `.env` file:
   ```env
   DATABASE_URL="postgresql://machimango:machimango123@localhost:5432/machimango?schema=public"
   JWT_SECRET="your-super-secret-jwt-key-change-this"
   NODE_ENV="development"
   PORT=3001
   FRONTEND_URL="http://localhost:3000"
   ```

   Frontend (`apps/web/.env.local`):
   ```bash
   cp apps/web/.env.example apps/web/.env.local
   ```
   
   Update the `.env.local` file:
   ```env
   NEXT_PUBLIC_API_URL=http://localhost:3001
   ```

5. **Run database migrations**
   ```bash
   npm run db:generate
   npm run db:migrate
   ```

6. **Start development servers**
   ```bash
   npm run dev
   ```

   This will start:
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:3001
   - API Documentation: http://localhost:3001/api/docs

## 📝 Available Scripts

### Root Level
- `npm run dev` - Start all apps in development mode
- `npm run build` - Build all apps for production
- `npm run start` - Start all apps in production mode
- `npm run lint` - Lint all apps
- `npm run format` - Format code with Prettier

### Database
- `npm run db:generate` - Generate Prisma client
- `npm run db:migrate` - Run database migrations
- `npm run db:studio` - Open Prisma Studio (database GUI)

### Individual Apps
```bash
cd apps/web
npm run dev          # Start Next.js dev server
npm run build        # Build for production
npm run start        # Start production server

cd apps/api
npm run dev          # Start NestJS dev server
npm run build        # Build for production
npm run start:prod   # Start production server
```

## 🔐 Default User Roles

Create users through the API or database:

- **Admin**: Full system access
- **Manager**: Branch-level inventory and financial management
- **Crew**: View-only transaction processing

## 🛠️ Technology Stack

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **UI Components**: Radix UI
- **State Management**: Zustand
- **Data Fetching**: TanStack Query (React Query)
- **Form Handling**: React Hook Form + Zod
- **HTTP Client**: Axios

### Backend
- **Framework**: NestJS
- **Language**: TypeScript
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Authentication**: JWT (Passport)
- **API Documentation**: Swagger/OpenAPI
- **Validation**: class-validator

### DevOps
- **Monorepo**: Turborepo
- **Package Manager**: npm workspaces
- **Containerization**: Docker
- **Database**: PostgreSQL 16

## 📚 API Documentation

Once the backend is running, visit:
- Swagger UI: http://localhost:3001/api/docs

## 🔧 Development

### Adding a New Module

1. Generate NestJS module:
   ```bash
   cd apps/api
   nest g module modules/your-module
   nest g service modules/your-module
   nest g controller modules/your-module
   ```

2. Add to `app.module.ts`

### Database Changes

1. Update `apps/api/prisma/schema.prisma`
2. Generate migration:
   ```bash
   npm run db:migrate
   ```

## 🧪 Testing

```bash
# Unit tests
cd apps/api
npm run test

# E2E tests
npm run test:e2e

# Coverage
npm run test:cov
```

## 🚢 Production Deployment

1. **Build all apps**
   ```bash
   npm run build
   ```

2. **Set environment variables** for production

3. **Run migrations**
   ```bash
   cd apps/api
   npm run db:migrate:deploy
   ```

4. **Start production servers**
   ```bash
   npm run start
   ```

## 📄 License

Private - Machi Mango Internal Use Only

## 👥 Support

For support, contact the development team.
