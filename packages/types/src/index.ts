// User types
export enum UserRole {
  ADMIN = 'ADMIN',
  MANAGER = 'MANAGER',
  CREW = 'CREW',
}

export enum UserStatus {
  ACTIVE = 'ACTIVE',
  INACTIVE = 'INACTIVE',
  SUSPENDED = 'SUSPENDED',
}

export interface User {
  id: string;
  email: string;
  username: string;
  firstName: string;
  lastName: string;
  role: UserRole;
  status: UserStatus;
  branchId?: string;
  createdAt: Date;
  updatedAt: Date;
  lastLoginAt?: Date;
}

// Discount types
export enum DiscountType {
  NONE = 'NONE',
  PWD = 'PWD',
  SENIOR_CITIZEN = 'SENIOR_CITIZEN',
  REGULAR = 'REGULAR',
}

// Order types
export enum OrderStatus {
  PENDING = 'PENDING',
  COMPLETED = 'COMPLETED',
  CANCELLED = 'CANCELLED',
}

export enum PaymentMethod {
  CASH = 'CASH',
  CARD = 'CARD',
  GCASH = 'GCASH',
  PAYMAYA = 'PAYMAYA',
}

// API Response types
export interface ApiResponse<T = any> {
  success: boolean;
  data?: T;
  message?: string;
  error?: string;
}

export interface PaginatedResponse<T> extends ApiResponse<T[]> {
  total: number;
  page: number;
  limit: number;
  totalPages: number;
}
