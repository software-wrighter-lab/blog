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
Typing table (Mike, 12-07: types always inferred, never written; compare languages by group: checked, written, inferred, other aspects). Run here: X_eTaL (:: refused, 1 + "a" type-mismatch), BQN 'b', J domain error, ngn/k type error, Uiua @b, node "1a". Not run: APL/APL2, Futhark, Haskell, Rust, CL, Scheme, Clojure, TypeScript, Python (standard behavior). Episode 11 lesson exists (uncommitted at 12-07 14:39): scenes recap, types, type-vars, type-shape, type-error, read-error, type-quote, shape-run, lint-groups, lint-shape, lint-unused, lint-bang, lint-lambda, explain, fix, levels, allow, summary, next (eager, lazy, it), exercise. Its narration says "you rarely write one"; X_eTaL T4 says none can be written. Video (Mike, 12-07): VHs4elhPJB4, unlisted, public 12-08; title from lessons/al-11-check/title.txt (X_eTaL-video 8874c29, 4:06). Followed the lesson as committed (8874c29), every example run at the pin (dec771ee); outputs are X_eTaL's. -->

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
ᵘd̲ouble ← { ⍵ × 2 }
ᵘl̲ast ← [f̲irst r̲ev]
```

```
$ xetal type t.xtl
u:m_ean : Int -> Float
u:d_ouble : Num a => a -> a
u:l_ast : a -> a
```

### A type variable

The letter `a` is a type variable: it stands for any type, so one function works on many. The rule before the double arrow, `Num a =>`, says `a` must be a number, so `ᵘd̲ouble`{:.language-xetal} takes an integer or a float. `ᵘl̲ast`{:.language-xetal} has no such rule: it takes numbers, or text.

```xetal
ᵘd̲ouble 3                                  ⍝ 6
ᵘd̲ouble 1.5                                ⍝ 3.0
ᵘl̲ast 3 1 4                                ⍝ 4
ᵘl̲ast "hello"                              ⍝ o
```

### A type names the item, not the shape

A list of numbers and one number are both `Int`. An X_eTaL type says what kind of item an array holds, and nothing about how many or how they are arranged:

```xetal
v ← 3 1 4 1 5                              ⍝ v : Int
n ← 7                                      ⍝ n : Int
```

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

Give `ᵘh̲alf`{:.language-xetal} some text, and the program is refused. It is refused before it runs, so `start` is never printed:

```xetal
ᵘh̲alf ← { ⍵ ÷ 2 }
p̲rint! "start"
ᵘh̲alf "ten"
```

The error says where, what was expected and what was found, and a hint says what to write instead:

```
$ xetal run half.xtl
error[type-mismatch]: expected a number, found Char
 --> half.xtl:3:1
  |
3 | u:h_alf "ten"
  | ^^^^^^^^^^^^^
  |         ----- a string: a vector of Char
  = help: a string is text, not a number: write a number without quotes
```

### A missing quote

Forget the quote on a function, and `e̲ach`{:.language-xetal} is given a number where it wants a function. The note shows the type `e̲ach`{:.language-xetal} expects, and the hint asks the right question:

```xetal
ᵘd̲ouble ← { ⍵ × 2 }
ᵘd̲ouble e̲ach 1 2 3
```

```
$ xetal run quote.xtl
error[type-mismatch]: expected a -> b, found a number
 --> quote.xtl:2:11
  |
2 | u:d_ouble e_ach 1 2 3
  |           ^^^^^^^^^^^
  = note: `e_ach` has type (a -> b) -> a -> b
  = help: a value is applied as if it were a function: is there an argument too many, or a function passed without its quote?
```

Written `'ᵘd̲ouble e̲ach 1 2 3`{:.language-xetal}, it gives `2 4 6`.

### Shapes, when it runs

Shapes are not in the type. So two numbers plus three numbers passes the type check, and fails when it runs:

```xetal
1 2 + 1 2 3
```

```
$ xetal type shape.xtl
Int
$ xetal run shape.xtl
error[shape-mismatch]: shapes differ: 2 and 3
 --> shape.xtl:1:1
  |
1 | 1 2 + 1 2 3
  | ^^^^^^^^^^^
```

## Lints: code that works, but could be better

<img src="{{ '/assets/images/posts/block-lint-roller.webp' | relative_url }}" class="no-invert" alt="A lint roller, its sticky paper half used" style="float: left; width: 150px; margin: 0.3em 1.2em 0.4em 0;">

A type error stops a program; a lint doesn't. A lint finds code that works, but could be better. `xetal lint` has 35 checks, in six groups: correctness (5), suspicious (10), style (7), complexity (1), pedantic (11) and deprecated (1).

One lint follows shapes, and finds the mistake above before the program runs:

```
$ xetal lint shape.xtl
warning[shape-mismatch]: these shapes differ: 2 and 3, so this fails at run time (item by item, only a single value extends) at shape.xtl:1:1
  note: `shape-mismatch` is in group `correctness`; xetal lint --explain shape-mismatch
```

A parameter that is never used: lint says so, and how to mark one on purpose.

```xetal
ᵘf̲irstOf ← { x y → x }
```

```
$ xetal lint pick.xtl
warning[unused-binding]: parameter `y` is never used; write `_u` for a parameter nothing reads at pick.xtl:1:19
  note: `unused-binding` is in group `suspicious`; xetal lint --explain unused-binding
```

A function that prints has an effect, so its name should end in a bang, and lint gives the name to use:

```xetal
ᵘs̲ay ← { x → p̲rint! x }
```

```
$ xetal lint say.xtl
warning[missing-bang]: function `u:s_ay` calls `p_rint!`, an effect, but its name has no `!`: write `u:s_ay!` at say.xtl:1:1
  note: `missing-bang` is in group `style`; xetal lint --explain missing-bang
```

And this lambda only passes its argument on to negate, so the quoted name says the same thing:

```xetal
'{ x → n̲eg x } e̲ach 1 2 3
```

```
$ xetal lint lam.xtl
warning[redundant-lambda]: this lambda only passes its arguments to `n_eg`: write `'n_eg`
  note: `redundant-lambda` is in group `complexity`; xetal lint --explain redundant-lambda
```

Every lint explains itself, what it does and why:

```
$ xetal lint --explain redundant-lambda
redundant-lambda (complexity, warn by default)

What it does: warns on a lambda whose body only applies a built-in or a named
function to its parameters, in order (`{ x -> n_eg x }`, `{ a b -> a + b }`),
or returns its one parameter (`{ x -> x }`).

Why: the quoted name says the same thing in fewer tokens, and a reader does
not have to check what the lambda adds.
```

Many can fix the code for you. The lambda becomes the quoted name:

```
$ xetal lint --fix lam.xtl
fixed 1 finding(s) in lam.xtl
```

```xetal
'n̲eg e̲ach 1 2 3
```

### Warn, allow, deny

Each lint has a level. Most give a warning. The pedantic ones are allowed, until you ask for them. Deny makes a finding an error, and the command fails:

```
$ xetal lint -D style say.xtl
error[missing-bang]: function `u:s_ay` calls `p_rint!`, an effect, but its name has no `!`: write `u:s_ay!` at say.xtl:1:1
  note: `missing-bang` is in group `style`; xetal lint --explain missing-bang
0 warning(s), 1 error(s)
error[lint-denied]: 1 denied lint finding(s)
```

## Allowing one
{: .pos-right}

<figure class="outdent-left" style="text-align: center;"><img src="{{ '/assets/images/posts/block-wall-switch.webp' | relative_url }}" class="no-invert" alt="A light switch on a wall plate, switched on" style="width: 110px;"></figure>

Sometimes the code is written that way on purpose. A global that changes is a warning:

```
$ xetal lint g.xtl
warning[global-mutable]: `n!` is a global that changes: keep the state in a function, or `# lint: allow global-mutable` where a global is the point at g.xtl:1:1
```

A comment in the code allows one lint, on the line below it, and nothing is reported:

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

## In short, and next time

- `xetal type` works out every type, so you never write one (and can't). A type variable lets one function work at many types; a type names the item, not the shape.
- A type error stops the program before it runs, and says where, what was expected, what was found and what to write instead.
- Shapes are checked when it runs; the shape lint finds a sure mismatch first.
- `xetal lint` finds code that could be better, in six groups; `--explain` says why, `--fix` rewrites it, each lint has a level, and `# lint: allow` keeps code that is meant.

Episode 12 is about when arguments are worked out: eager by default, lazy on request, and macros that say "it". An argument is worked out before the call, so both branches print:

```xetal
ᵘe̲ager ← { c a b → c ? a ◆ b }
(̲1 ᵘe̲ager p̲rint! "then")̲ p̲rint! "else"    ⍝ prints then, else; gives then
```

A tilde makes an argument lazy, and only the chosen branch prints:

```xetal
ᵘl̲azy ← { c ~a ~b → c ? a ◆ b }
(̲1 ᵘl̲azy p̲rint! "then")̲ p̲rint! "else"     ⍝ prints then; gives then
```

And a macro can give a name to your code:

```xetal
"x:" u̲se< "Macros"
c"3 + 4" ˣw̲ith< c"it × it"                  ⍝ 49
```

Before the next episode, run lint on a program of your own, then ask one lint to explain itself.
