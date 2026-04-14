// Color map — Supabase stores hex, we map to Tailwind classes
export function colorClass(hex: string): string {
  const map: Record<string, string> = {
    '#1D9E75': 'bg-emerald-500',
    '#378ADD': 'bg-blue-500',
    '#BA7517': 'bg-amber-500',
    '#D4537E': 'bg-pink-500',
    '#7C3AED': 'bg-violet-600',
    '#DC2626': 'bg-red-600',
    '#0891B2': 'bg-cyan-600',
    '#65A30D': 'bg-lime-600',
  }
  return map[hex] ?? 'bg-gray-500'
}