/**
 * Calculate PWD/Senior Citizen discount (20% mandated by Philippine law)
 */
export function calculatePWDSeniorDiscount(amount: number): number {
  return amount * 0.2;
}

/**
 * Apply discount to amount
 */
export function applyDiscount(amount: number, discountPercentage: number): number {
  return amount - (amount * discountPercentage) / 100;
}

/**
 * Calculate total with discount
 */
export function calculateTotal(subtotal: number, discountAmount: number): number {
  return subtotal - discountAmount;
}

/**
 * Format Philippine Peso currency
 */
export function formatPHP(amount: number): string {
  return new Intl.NumberFormat('en-PH', {
    style: 'currency',
    currency: 'PHP',
  }).format(amount);
}

/**
 * Generate order number
 */
export function generateOrderNumber(branchCode: string): string {
  const date = new Date();
  const year = date.getFullYear().toString().slice(-2);
  const month = (date.getMonth() + 1).toString().padStart(2, '0');
  const day = date.getDate().toString().padStart(2, '0');
  const timestamp = Date.now().toString().slice(-6);
  
  return `${branchCode}-${year}${month}${day}-${timestamp}`;
}

/**
 * Check if inventory is below reorder level
 */
export function isLowStock(quantity: number, reorderLevel: number): boolean {
  return quantity <= reorderLevel;
}
