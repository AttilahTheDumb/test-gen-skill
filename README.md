# /test-gen — Behaviour-First Test Generation for Claude Code

A Claude Code slash command that generates meaningful tests by reasoning about what your code *promises to do* — not just what functions exist.

## The difference

Most AI test generators map one function → one test. That produces tests that pass even when the code is wrong.

`/test-gen` maps one *behaviour* → one *test case*:

- ✅ `it('returns empty array when no users match the filter')`
- ❌ `it('tests getUsers')`

Every generated test exists because it catches a specific, realistic bug.

## What it does

1. **Detects your environment** — language, test framework (Jest, Vitest, pytest, Go testing, RSpec, and more), file conventions
2. **Studies your existing tests** — matches your naming style, assertion style, and mocking patterns exactly
3. **Analyses behaviours, not functions** — identifies what the code promises: return values, error cases, boundary conditions, side effects
4. **Shows you the plan first** — presents a structured test plan before generating anything
5. **Writes and runs** — generates the test file, runs it, fixes its own mistakes, flags real bugs it discovers

## Install

```bash
# Global (available in every project)
mkdir -p ~/.claude/commands
curl -fsSL -o test-gen.md.download \
  https://raw.githubusercontent.com/AttilahTheDumb/test-gen-skill/45aca3be7a30a885feec2b4569166b9ca046559e/test-gen.md
# Review the downloaded command, then install if the destination is free.
cp -n test-gen.md.download ~/.claude/commands/test-gen.md
```

Or clone and copy:

```bash
git clone https://github.com/AttilahTheDumb/test-gen-skill
mkdir -p ~/.claude/commands
cp -n test-gen-skill/test-gen.md ~/.claude/commands/
```

Restart Claude Code. That's it.

## Usage

```
/test-gen src/auth/login.ts
/test-gen utils/pricing.py
/test-gen                     ← prompts you to choose a target
```

## Supported frameworks

| Language | Frameworks |
|----------|-----------|
| JavaScript / TypeScript | Jest, Vitest, Mocha |
| Python | pytest, unittest |
| Go | built-in `testing` |
| Ruby | RSpec, Minitest |
| Rust | built-in `#[test]` |
| PHP | PHPUnit |

## Requirements

- [Claude Code](https://claude.ai/code)
