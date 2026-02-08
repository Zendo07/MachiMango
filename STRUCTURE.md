# MachiMango - Complete Folder Structure

```
MachiMango/
│
├── 📁 apps/                           # Application packages
│   │
│   ├── 📁 web/                        # Next.js Frontend Application
│   │   ├── 📁 src/
│   │   │   ├── 📁 app/               # Next.js 14 App Router
│   │   │   │   ├── layout.tsx        # Root layout with providers
│   │   │   │   ├── page.tsx          # Home page
│   │   │   │   ├── providers.tsx     # React Query & Toast providers
│   │   │   │   ├── 📁 admin/         # Admin portal routes (create these)
│   │   │   │   ├── 📁 manager/       # Manager portal routes (create these)
│   │   │   │   └── 📁 crew/          # Crew portal routes (create these)
│   │   │   │
│   │   │   ├── 📁 components/        # Reusable React components (create these)
│   │   │   │   ├── 📁 ui/            # shadcn/ui components
│   │   │   │   ├── 📁 layout/        # Header, Sidebar, Footer
│   │   │   │   ├── 📁 forms/         # Form components
│   │   │   │   └── 📁 features/      # Feature-specific components
│   │   │   │
│   │   │   ├── 📁 lib/               # Utilities & configurations
│   │   │   │   ├── api-client.ts     # Axios instance with interceptors
│   │   │   │   └── utils.ts          # Helper functions
│   │   │   │
│   │   │   ├── 📁 hooks/             # Custom React hooks (create these)
│   │   │   │   ├── useAuth.ts
│   │   │   │   ├── useInventory.ts
│   │   │   │   └── useOrders.ts
│   │   │   │
│   │   │   ├── 📁 styles/            # Global styles
│   │   │   │   └── globals.css       # Tailwind directives
│   │   │   │
│   │   │   └── 📁 types/             # Frontend-specific types (create these)
│   │   │
│   │   ├── 📁 public/                # Static assets (create as needed)
│   │   │   ├── images/
│   │   │   └── icons/
│   │   │
│   │   ├── .env.example              # Environment variables template
│   │   ├── .env.local                # Local environment (create from example)
│   │   ├── .eslintrc.json            # ESLint configuration
│   │   ├── next.config.js            # Next.js configuration
│   │   ├── postcss.config.js         # PostCSS configuration
│   │   ├── tailwind.config.js        # Tailwind CSS configuration
│   │   ├── tsconfig.json             # TypeScript configuration
│   │   └── package.json              # Frontend dependencies
│   │
│   └── 📁 api/                        # NestJS Backend Application
│       ├── 📁 src/
│       │   ├── main.ts               # Application entry point
│       │   ├── app.module.ts         # Root module
│       │   │
│       │   ├── 📁 common/            # Shared utilities
│       │   │   └── 📁 prisma/
│       │   │       ├── prisma.module.ts
│       │   │       └── prisma.service.ts
│       │   │
│       │   ├── 📁 config/            # Configuration files (create as needed)
│       │   │
│       │   └── 📁 modules/           # Feature modules
│       │       │
│       │       ├── 📁 auth/          # 🔐 Authentication Module
│       │       │   ├── auth.module.ts
│       │       │   ├── auth.service.ts
│       │       │   ├── auth.controller.ts
│       │       │   ├── 📁 dto/
│       │       │   │   └── index.ts
│       │       │   ├── 📁 guards/
│       │       │   │   ├── jwt-auth.guard.ts
│       │       │   │   ├── local-auth.guard.ts
│       │       │   │   └── roles.guard.ts
│       │       │   ├── 📁 strategies/
│       │       │   │   ├── jwt.strategy.ts
│       │       │   │   └── local.strategy.ts
│       │       │   └── 📁 decorators/
│       │       │       └── index.ts
│       │       │
│       │       ├── 📁 users/         # 👥 User Management Module
│       │       │   ├── users.module.ts
│       │       │   ├── users.service.ts
│       │       │   └── users.controller.ts
│       │       │
│       │       ├── 📁 branches/      # 🏢 Branch Management (expand)
│       │       │   └── branches.module.ts
│       │       │
│       │       ├── 📁 inventory/     # 📦 Inventory Management (expand)
│       │       │   ├── inventory.module.ts
│       │       │   ├── inventory.service.ts    (create)
│       │       │   ├── inventory.controller.ts (create)
│       │       │   └── 📁 dto/                 (create)
│       │       │
│       │       ├── 📁 menu/          # 🍽️ Menu Management (expand)
│       │       │   ├── menu.module.ts
│       │       │   ├── menu.service.ts         (create)
│       │       │   ├── menu.controller.ts      (create)
│       │       │   └── 📁 dto/                 (create)
│       │       │
│       │       ├── 📁 orders/        # 🛒 Sales & Orders (expand)
│       │       │   ├── orders.module.ts
│       │       │   ├── orders.service.ts       (create)
│       │       │   ├── orders.controller.ts    (create)
│       │       │   └── 📁 dto/                 (create)
│       │       │
│       │       ├── 📁 restock/       # 📮 Restock Orders (expand)
│       │       │   ├── restock.module.ts
│       │       │   ├── restock.service.ts      (create)
│       │       │   ├── restock.controller.ts   (create)
│       │       │   └── 📁 dto/                 (create)
│       │       │
│       │       └── 📁 reports/       # 📊 Reports & Analytics (expand)
│       │           ├── reports.module.ts
│       │           ├── reports.service.ts      (create)
│       │           └── reports.controller.ts   (create)
│       │
│       ├── 📁 prisma/                # Database
│       │   ├── schema.prisma         # Database schema
│       │   ├── 📁 migrations/        # Database migrations (auto-generated)
│       │   └── seed.ts               # Database seeding (create)
│       │
│       ├── 📁 test/                  # E2E tests (create)
│       │
│       ├── .env.example              # Environment variables template
│       ├── .env                      # Local environment (create from example)
│       ├── nest-cli.json             # NestJS CLI configuration
│       ├── tsconfig.json             # TypeScript configuration
│       └── package.json              # Backend dependencies
│
├── 📁 packages/                      # Shared packages
│   │
│   ├── 📁 types/                     # Shared TypeScript types
│   │   ├── 📁 src/
│   │   │   └── index.ts              # Type definitions
│   │   └── package.json
│   │
│   └── 📁 shared/                    # Shared utilities
│       ├── 📁 src/
│       │   └── index.ts              # Utility functions
│       └── package.json
│
├── 📄 Configuration Files
│   ├── .gitignore                    # Git ignore rules
│   ├── .prettierrc                   # Prettier configuration
│   ├── docker-compose.yml            # PostgreSQL setup
│   ├── package.json                  # Root workspace configuration
│   ├── tsconfig.json                 # Root TypeScript config
│   └── turbo.json                    # Monorepo build configuration
│
├── 📄 Documentation
│   ├── README.md                     # Main documentation
│   ├── QUICKSTART.md                 # Quick start guide
│   └── STRUCTURE.md                  # This file
│
└── 📄 Scripts
    └── setup.sh                      # Automated setup script
```

## 📋 Module Breakdown

### ✅ Completed Modules
1. **Auth Module** - Full authentication with JWT, guards, and decorators
2. **Users Module** - Complete CRUD operations for user management
3. **Prisma Setup** - Database schema with all tables and relationships

### 🚧 To Be Implemented (Follow same pattern as Users module)

Each module should have:
- `[feature].module.ts` - NestJS module
- `[feature].service.ts` - Business logic
- `[feature].controller.ts` - API endpoints
- `dto/` folder - Data Transfer Objects for validation

**Priority Order:**
1. **Branches Module** - Branch management
2. **Inventory Module** - Stock tracking and management
3. **Menu Module** - Menu items and recipes
4. **Orders Module** - Sales transactions with PWD/Senior discounts
5. **Restock Module** - Purchase orders to suppliers
6. **Reports Module** - Business analytics and reporting

## 🎨 Frontend Structure Pattern

Each portal (Admin/Manager/Crew) should have:
```
app/[portal]/
├── layout.tsx          # Portal-specific layout
├── page.tsx            # Dashboard
├── inventory/          # Inventory pages
├── orders/             # Orders pages
├── reports/            # Reports pages
└── settings/           # Settings pages
```

## 🔑 Key Technologies by Layer

### Presentation Layer (Frontend)
- Next.js 14 with App Router
- TypeScript for type safety
- Tailwind CSS for styling
- React Query for data fetching
- Axios for HTTP requests

### Application Layer (Backend)
- NestJS framework
- Passport.js for authentication
- class-validator for input validation
- Swagger for API documentation

### Data Layer
- PostgreSQL database
- Prisma ORM
- Migrations for schema versioning

## 📝 Next Steps

1. Run `./setup.sh` to initialize the project
2. Create seed data in `apps/api/prisma/seed.ts`
3. Implement remaining backend modules
4. Build frontend UI components
5. Create portal-specific pages
6. Add comprehensive testing
