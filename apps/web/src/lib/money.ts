const formatter = new Intl.NumberFormat("en-US", {
  style: "currency",
  currency: "USD",
});

export function formatCents(cents: number): string {
  return formatter.format(cents / 100);
}

export function parseDollarsToCents(input: string): number | null {
  const cleaned = input.replace(/[$,\s]/g, "");
  if (!cleaned) return null;
  const value = Number(cleaned);
  if (!Number.isFinite(value) || value <= 0) return null;
  return Math.round(value * 100);
}

export function signedCents(cents: number): string {
  const formatted = formatCents(Math.abs(cents));
  if (cents > 0) return `+${formatted}`;
  if (cents < 0) return `−${formatted}`;
  return formatted;
}

export const CATEGORY_LABELS: Record<string, string> = {
  food: "Food",
  groceries: "Groceries",
  bills: "Bills",
  rent: "Rent",
  transit: "Transit",
  shopping: "Shopping",
  subs: "Subscriptions",
  income: "Income",
  transfer: "Transfer",
  other: "Other",
};
