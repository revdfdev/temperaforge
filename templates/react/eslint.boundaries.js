// Feature boundaries from AGENTS.md. Managed by the template; import it from eslint.config.js.
const deepFeature = {
  group: ['@/features/*/*', '**/features/*/*'],
  message: "Import another feature through its index.ts, e.g. '@/features/payroll'. Inside a feature, use relative imports.",
}

export default [
  {
    files: ['src/**/*.{ts,tsx}'],
    rules: { 'no-restricted-imports': ['error', { patterns: [deepFeature] }] },
  },
  {
    // The app shell may import pages directly so routes can be lazy-loaded per page.
    files: ['src/App.tsx', 'src/app/**/*.{ts,tsx}', 'src/routes/**/*.{ts,tsx}'],
    rules: { 'no-restricted-imports': 'off' },
  },
  {
    files: ['src/core/**/*.{ts,tsx}', 'src/shared/**/*.{ts,tsx}'],
    rules: {
      'no-restricted-imports': ['error', {
        patterns: [{ group: ['@/features/*', '**/features/*'], message: 'core/ and shared/ never import features.' }],
      }],
    },
  },
]
