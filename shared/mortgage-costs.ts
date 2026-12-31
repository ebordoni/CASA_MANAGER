import type { Row } from "./model.js";

export function estimateMortgageOfferCosts(costs: Row[], years: number) {
  let total = 0;
  let estimated = 0;
  const yearlyFrequency: Record<string, number> = {
    monthly: 12,
    quarterly: 4,
    semiannual: 2,
    annual: 1,
  };
  for (const cost of costs) {
    if (typeof cost.amount !== "number") continue;
    const frequency = String(cost.frequency);
    const occurrences =
      frequency === "one_off"
        ? 1
        : frequency === "per_use" && typeof cost.annual_uses === "number"
          ? cost.annual_uses * years
          : (yearlyFrequency[frequency] ?? NaN) * years;
    if (!Number.isFinite(occurrences)) continue;
    const next = total + cost.amount * occurrences;
    if (!Number.isSafeInteger(next)) continue;
    total = next;
    estimated++;
  }
  return { total: estimated ? total : null, missing: costs.length - estimated };
}
