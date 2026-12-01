---
name: effect-ts-expert
description: Expert guidance for Effect-TS architecture, typed error design, Layers, services, concurrency, resource management, and meaningful Effect refactoring. Use when the user explicitly asks for Effect patterns or the task materially changes Effect architecture. Do not use merely because a file imports Effect or a repository uses Effect.
source: https://github.com/Effect-TS/effect/blob/main/.agents/skills/effect-development/SKILL.md
---

# Effect-TS Expert

The `effect` package ships its own agent docs, matched to the installed
version. Use them as targeted reference, not ambient context. Do not take
Effect API names from memory or external docs: they change between versions.

## Find the installed docs

From the package you are changing, find the installed `effect`:

```sh
node -p "require.resolve('effect/package.json')"
```

Its folder holds:

- `AGENTS.md` (or `LLMS.md`): how to write Effect code.
- `ai-docs/src/`: examples by topic (effects, streams, schedules, testing, SQL,
  HTTP, AI, ...). Start at `ai-docs/src/index.md`.
- `src/`: the source. Check every API name and signature here.

If the installed version ships no `AGENTS.md`, use its source and type
definitions, and say that the docs are missing.

## Work

1. Identify the Effect APIs and concepts the change involves.
2. Search `AGENTS.md` and `ai-docs/src` for those names and concepts. Read the
   matching sections and examples.
3. Check the names and signatures in the installed source.
4. Read nearby code and tests for the project's conventions. The project's own
   rules (AGENTS.md, CLAUDE.md, skills, ADRs) win where they are stricter.

The task is ready when every material Effect API or pattern has matching
guidance in the installed docs or the project's rules, or a search has shown
that none exists.
