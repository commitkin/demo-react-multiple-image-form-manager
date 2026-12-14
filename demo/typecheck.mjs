import { execFileSync } from 'node:child_process'
import { test } from 'node:test'

// Forward the existing package command and its diagnostics to Commitkin's Node reporter.
test('npm run typecheck', () => {
  try {
    process.stdout.write(execFileSync('npm', ['run', 'typecheck'], { encoding: 'utf8' }))
  } catch (error) {
    if (!error.stdout) throw error
    process.stdout.write(error.stdout)
    throw new Error(error.stdout.trim(), { cause: error })
  }
})
