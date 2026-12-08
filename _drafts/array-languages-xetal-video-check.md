---
layout: post
title: "Array Languages #31: Check It, Types and Lints in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, types, type-inference, type-errors, lint, linter, explain, fix, video, teaching]
keywords: "X_eTaL types, type inference, xetal type, type-mismatch, a type error before the program runs, xetal lint, lint groups, correctness, suspicious, style, complexity, pedantic, deprecated, redundant-lambda, lint --explain, lint --fix, lint: allow, array languages video series"
abstract: "Thirty-first in the Array Languages series: episode 11 of the video series that teaches array programming with X_eTaL, about checking a program before it runs. xetal type infers every function's type without a single annotation, and a type error is found, placed and explained before anything runs. xetal lint finds code that works but could be better, in six groups; every lint explains itself, many fix the code for you, and a comment allows one where it is meant."
series: "Array Languages"
series_part: 31
date: 2026-12-08 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=VHs4elhPJB4"
video_title: "Check It: Types and Lints in X_eTaL, Before It Runs: Array Languages #11"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-07), Mike asked: "start al#31 based on work starting now in -videos repo".
Source: X_eTaL-video saga step 019-al-11-script (lessons/al-11-check/, not started at 12-07 ~11:15: no lesson files yet) and docs/array-languages-video-series-plan.md row 11 ("Check it: types and lints (xetal type, xetal lint, --explain, --fix, # lint: allow)", 8 min); episode 10's preview (AL #30's next-time section). Every example here run at X_eTaL-video's pin (dec771ee): mean's type, the half type error, redundant-lambda with --explain; lint --list: 35 lints, groups complexity 1, correctness 5, deprecated 1, pedantic 11, style 7, suspicious 10.
Episode 11 ends with a preview of episode 12 (eager and lazy, the ~ parameter, w_ith< binding it): AL #32, 12/09; no forward link until it's live.
Lead image: block-roller-checklist (Mike), green screen keyed out.
Typing table (Mike, 12-07: types always inferred, never written; compare languages by group: checked, written, inferred, other aspects). Run here: X_eTaL (:: refused, 1 + "a" type-mismatch), BQN 'b', J domain error, ngn/k type error, Uiua @b, node "1a". Not run: APL/APL2, Futhark, Haskell, Rust, CL, Scheme, Clojure, TypeScript, Python (standard behavior). Episode 11 lesson exists (uncommitted at 12-07 14:39): scenes recap, types, type-vars, type-shape, type-error, read-error, type-quote, shape-run, lint-groups, lint-shape, lint-unused, lint-bang, lint-lambda, explain, fix, levels, allow, summary, next (eager, lazy, it), exercise. Its narration says "you rarely write one"; X_eTaL T4 says none can be written. Video (Mike, 12-07): VHs4elhPJB4, unlisted, public 12-08; title from lessons/al-11-check/title.txt (X_eTaL-video 8874c29, 4:06). TODO: follow the lesson as committed (its scenes, examples and order); the episode 12 preview. -->

<img src="{{ '/assets/images/posts/block-roller-checklist.webp' | relative_url }}" class="post-marker no-invert" alt="An ink roller beside a clipboard holding a code review checklist: correctness, complexity and pedantic ticked; suspicious, style, deprecated and idiomatic not yet" style="width: 205px;">

Episode 11 of my video series on array programming is about checking a program before it runs. Episode 10 ended with a preview: a type error found before anything ran, and a lint that found a simpler way to write a lambda. This episode is the whole story: what `xetal type` infers, what a type error tells you, and what `xetal lint` finds, explains and fixes.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Check It: Types and Lints in X_eTaL, Before It Runs: Array Languages #11](https://www.youtube.com/watch?v=VHs4elhPJB4)<br>[![Video](https://img.youtube.com/vi/VHs4elhPJB4/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=VHs4elhPJB4) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video) |
| **Related posts** | [Pipelines and Function Composition](/2026/12/07/array-languages-xetal-video-pipelines/), [Functions as Values](/2026/12/04/array-languages-xetal-video-functions/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Types, inferred

X_eTaL has static types, and you never write one: a program has no syntax for a type. `xetal type` works out the type of every function from how it is used. The mean from episode 10 takes integers and gives a float, because dividing does:

```xetal
ᵘm̲ean ← ['+ r̲/ ÷ t̲ally]
ᵘm̲ean 1 2 3 4                                      ⍝ 2.5
```

```
$ xetal type mean.xtl
u:m_ean : Int -> Float
```

TODO: the episode's other types (as the lesson shows them).

Never means never, for now. X_eTaL reserves `::` for signature lines, to come later and to be checked against what is inferred, so they can't drift from the code; today a program that writes one is refused (`u:h̲alf :: Int -> Float` is `error[unexpected-char]` at the `::`). A comment such as `⍝ :: Int -> Float` above a definition is a convention for readers, not checked. And `--untyped` skips the check altogether, for an experiment.

## Typing, compared

Static or dynamic is only the first question. Here are the others this episode touches, for the languages in this series and a few for contrast: when types are checked, whether you write them, whether the language works them out, what it does with a number plus text, and whether an array's shape is part of its type.

| Group | Language | Checked | Types written | Inferred | `1 + "a"` | Shape in the type |
|-------|----------|---------|---------------|----------|-----------|-------------------|
| Array | APL, APL2 | dynamic, as it runs | never: there are none to write | no | `DOMAIN ERROR` | no: `LENGTH ERROR` and `RANK ERROR` as it runs |
| Array | BQN | dynamic | never | no | `'b'`: a character plus a number is a character | no |
| Array | J | dynamic | never | no | `domain error` | no |
| Array | K (ngn/k) | dynamic | never | no | `type error` | no |
| Array | Uiua | dynamic | never | no | `@b`, as BQN | no |
| Array | Futhark | static | optional | yes | refused | yes: sizes, `[n]i32` |
| Array | **X_eTaL** | **static, before it runs** | **never: no syntax for one** | **yes, every function** | **refused: `type-mismatch`** | **no: checked as it runs (one lint looks ahead)** |
| ML | Haskell | static | optional; top-level signatures by custom | yes, every function (Hindley-Milner, with type classes) | refused | no, short of type-level libraries |
| Systems | Rust | static | required on function signatures | inside a function body | refused | fixed-size arrays only: `[i32; 3]` |
| Lisp | Common Lisp | dynamic; SBCL also checks some while compiling | optional declarations (`declare`, `declaim`) | some, by the compiler | an error as it runs | in a declaration: `(simple-array fixnum (3))` |
| Lisp | Scheme | dynamic | never (Typed Racket adds them) | no | an error as it runs | no |
| Lisp | Clojure | dynamic | optional hints, for speed | no | an error as it runs | no |
| Script | JavaScript | dynamic | never | no | `"1a"` | no |
| Script | TypeScript | static, then erased before it runs | optional; `any` turns checking off | yes, within a function | `"1a"`, as JavaScript | tuples only |
| Script | Python | dynamic; hints checked by separate tools | optional hints | by the checking tool | `TypeError` as it runs | no |

X_eTaL sits in an unusual spot: static like Haskell and Rust, but with no way to write a type at all, which is closer to the array languages it grew from. The same "you write nothing" holds for shapes: like APL, it leaves shape out of the type and checks it when the program runs. Futhark is the array language that puts sizes in its types.

Lints are a separate question from types. Most languages leave them to a separate tool (Clippy for Rust, HLint for Haskell, ESLint for JavaScript, Ruff or Pylint for Python, clj-kondo for Clojure); X_eTaL's is built in, as `xetal lint`.

## A type error, before it runs

Give a number function some text, and the program is refused before it runs, with the place, what was expected and what was found, and a hint:

```xetal
ᵘh̲alf ← { ⍵ ÷ 2 }
ᵘh̲alf "ten"
```

```
error[type-mismatch]: expected a number, found Char
 --> half.xtl:2:1
  |
2 | u:h_alf "ten"
  | ^^^^^^^^^^^^^
  |         ----- a string: a vector of Char
  = help: a string is text, not a number: write a number without quotes
```

## Lints: code that works, but could be better

<img src="{{ '/assets/images/posts/block-lint-roller.webp' | relative_url }}" class="no-invert" alt="A lint roller, its sticky paper half used" style="float: left; width: 150px; margin: 0.3em 1.2em 0.4em 0;">

A type error stops a program; a lint doesn't. `xetal lint` knows 35 lints, in six groups: correctness, suspicious, style, complexity, pedantic and deprecated. This lambda only passes its argument on to negate, so the quoted name says the same thing:

```xetal
'{ x → n̲eg x } e̲ach 1 2 3
```

```
$ xetal lint lam.xtl
warning[redundant-lambda]: this lambda only passes its arguments to `n_eg`: write `'n_eg`
  note: `redundant-lambda` is in group `complexity`; xetal lint --explain redundant-lambda
```

Every lint explains itself: what it does, why, an example and what to write instead. Many can fix the code for you:

```
$ xetal lint --explain redundant-lambda
redundant-lambda (complexity, warn by default)

What it does: warns on a lambda whose body only applies a built-in or a named
function to its parameters, in order ...
$ xetal lint --fix lam.xtl
fixed 1 finding(s) in lam.xtl
```

```xetal
'n̲eg e̲ach 1 2 3
```

## Allowing one
{: .pos-right}

<figure class="outdent-left" style="text-align: center;"><img src="{{ '/assets/images/posts/block-wall-switch.webp' | relative_url }}" class="no-invert" alt="A light switch on a wall plate, switched on" style="width: 110px;"></figure>

Sometimes the code is meant. A comment allows a lint for the line below it, here a global that changes:

```xetal
⍝ lint: allow global-mutable
n! ← 0
```

That comment is one of three forms. Each takes a level (`allow`, `warn` or `deny`), then one or more names: a lint, a group, or `all`. Where the comment stands sets what it covers:

```xetal
⍝ lint-file: warn pedantic
⍝ lint: allow global-mutable
n! ← 0
X ← 1  ⍝ lint: allow upper-case-name
```

- `# lint-file:` covers the whole file: here it turns on the pedantic lints, which are off by default.
- `# lint:` on a line of its own covers the next statement, all of its lines.
- `# lint:` at the end of a line covers that line.

The narrowest scope wins, then the most specific name (a lint over its group, a group over `all`), then the last one written. The command line is the widest scope: `xetal lint -A`, `-W` and `-D` take the same names. A misspelled level or name in a comment is itself a finding (`unknown-lint`), so a typo never silently allows anything. `xetal run`, the REPL and the live demo read the same comments for the warnings they print.

`xetal lint --list` lists every lint with its group, default level and summary, and `xetal lint --explain NAME` says more about any one. The rules for the comments are in X_eTaL's [lint guide](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lint.md#4-setting-levels). Here is the whole list, as `--list` gives it, sorted by group:

<details markdown="1">
<summary>All 35 lints</summary>

| Group | Lint | Default | What it finds |
|-------|------|---------|--------------|
| complexity | `redundant-lambda` | warn | a lambda that only passes its arguments to a named function |
| correctness | `global-assigned-in-function` | warn | a function makes a local from a global of the same name (write the global h:) |
| correctness | `shape-mismatch` | warn | shapes that surely differ where they must agree (fails at run time) |
| correctness | `gensym-not-name` | warn | []G_ENSYM given a literal that is not a plain name |
| correctness | `ignored-argument` | warn | a copying macro that never reads one of its sides |
| correctness | `code-check` | deny | the inside of a code string a macro takes as code does not check on its own |
| deprecated | `deprecated-private` | warn | a library's bare top-level function (write it h:) |
| pedantic | `needless-bang` | allow | a `!` function that calls no effect |
| pedantic | `function-name-case` | allow | a function named UpperCamel (functions are lowerCamel) |
| pedantic | `upper-case-name` | allow | a variable named in all capitals |
| pedantic | `unused-anaphor` | allow | a call's text never reads a name the macro binds for it |
| pedantic | `macro-internals` | allow | a finding in code a macro wrote, not the call's text |
| pedantic | `shape-check-proven` | allow | an `r_equireShape` check the shape lint proves always passes |
| pedantic | `needless-raw-string` | allow | a raw string with no backslash, quote or newline (plain is the same) |
| pedantic | `escapes-could-be-raw` | allow | a string with several `\"` or `\\` escapes (clearer raw) |
| pedantic | `reject-undocumented` | allow | a macro rejects its call with a code its doc block never mentions |
| pedantic | `reject-unplaced` | allow | a []R_EJECT code with no place, so the error lands on the macro's name |
| pedantic | `missing-example` | allow | a macro with no `## >>` example in its doc block |
| style | `missing-bang` | warn | a function that calls an effect but has no `!` in its name |
| style | `global-mutable` | warn | a top-level `!` variable (a global that changes) |
| style | `shadowed-global` | warn | a parameter or local named like a top-level `!` variable (it hides it) |
| style | `underline-not-first` | warn | a function name underlined on a later letter (the first letter is) |
| style | `mutable-constant` | warn | a mutable variable named like a constant (UpperCamel) |
| style | `needless-raw-hashes` | warn | a raw string with more `#` than it needs |
| style | `string-kind` | warn | a plain string where a macro takes code, or a code string where it takes text |
| suspicious | `shadows-builtin` | warn | a parameter or local binding shadows a built-in |
| suspicious | `unknown-lint` | warn | a `# lint:` directive names no lint, group or level |
| suspicious | `unused-binding` | warn | a lambda parameter or local binding that is never used |
| suspicious | `int-condition` | warn | a guard whose condition is an Int (a count), not a truth |
| suspicious | `macro-capture` | warn | a macro binds a name the call's own text reads (a capture) |
| suspicious | `string-holds-directive` | warn | a line inside a string that reads as a `# lint:` directive |
| suspicious | `gensym-unused` | warn | a fresh name from []G_ENSYM that the macro never uses |
| suspicious | `reject-bad-place` | warn | a []R_EJECT code whose place is not left, right or call |
| suspicious | `takes-mismatch` | warn | a macro's `## takes:` line that its parameters contradict |
| suspicious | `binds-unwritten` | warn | a `## binds:` name that no text the macro writes contains |

</details>

TODO: the rest of the episode as the lesson is written.

## In short, and next time

- `xetal type` infers every function's type; you never write one, and can't.
- A type error is found before the program runs, with its place, what was expected and what was found.
- `xetal lint` finds code that works but could be better, in six groups; `--explain` says why, `--fix` rewrites it, and `# lint: allow` keeps it where it is meant.

TODO: the episode 12 preview (eager by default, the `~` lazy parameter, a macro that binds `it`), each example as the lesson runs it.
