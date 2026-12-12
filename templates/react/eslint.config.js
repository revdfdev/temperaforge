import js from '@eslint/js'
import tseslint from 'typescript-eslint'
import boundaries from './eslint.boundaries.js'

export default tseslint.config(
  { ignores: ['dist'] },
  js.configs.recommended,
  ...tseslint.configs.recommended,
  ...boundaries,
)
