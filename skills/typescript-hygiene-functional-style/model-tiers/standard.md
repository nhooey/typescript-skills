---
tier: standard
min-era: 2024
---

# Pure functional TypeScript: Tier 1–3 API inventories

## Tier 1: the language and its standard library

- Arrays, returned new: `map`, `filter`, `flatMap`, `reduce`, `toSorted`, `toReversed`, `toSpliced`, `with`, `at`, `Array.from`, `Array.prototype.includes`.
- Objects and maps: spread, `Object.entries`, `Object.fromEntries`, `Object.groupBy`, `Map.groupBy`, `new Map(entries)` built once and typed `ReadonlyMap`, `structuredClone` for a copy that must not share.
- Types: `readonly`, `Readonly<T>`, `ReadonlyArray<T>`, `ReadonlyMap`, `ReadonlySet`, `as const`, `satisfies`, discriminated unions and `never`.
- `Object.freeze` at the boundary, on data the shell hands in, where code outside the compiler's sight may try to write to it.
- Updating a nested object means rebuilding each level on the path: `{ ...d, a: { ...d.a, b: 1 } }`.
  More than two levels deep is the sign a flatter record would read better.

## Tier 2: remeda added

- Composition: `pipe` for a value through steps and `piped` for a reusable pipeline; remeda's functions work data-first, `R.map(xs, f)`, and data-last inside `pipe`, with types inferred through each step.
- Objects, returned new: `pick`, `omit`, `merge`, `mergeDeep`, `mapValues`, `mapKeys`, `setPath`.
- Arrays: `groupBy`, `indexBy`, `sortBy`, `uniqueBy`, `partition`, `chunk`, `sumBy`, `countBy`, `zip`, `first`, `last`.
- remeda rather than lodash: lodash's `set`, `remove` and `pull` change their argument in place.
  Import one of them, never both.

## Tier 3: Immer added

- `produce(base, (draft) => { ... })` writes to a draft and returns a new value that shares the unchanged parts and is deeply frozen by default, so a deep update reads as one change instead of a spread at every level.
- The draft's in-place writes stay inside the recipe; the recipe touches nothing else and returns nothing, or returns a whole new value.
- Use `produce` for nested updates and many updates in one step; a flat update is still a spread.
- `castImmutable` and the `Immutable<T>` type mark what `produce` returns as readonly to the compiler.
