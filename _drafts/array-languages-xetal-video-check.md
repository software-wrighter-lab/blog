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
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-07), Mike asked: "start al#31 based on work starting now in -videos repo".
Source: X_eTaL-video saga step 019-al-11-script (lessons/al-11-check/, not started at 12-07 ~11:15: no lesson files yet) and docs/array-languages-video-series-plan.md row 11 ("Check it: types and lints (xetal type, xetal lint, --explain, --fix, # lint: allow)", 8 min); episode 10's preview (AL #30's next-time section). Every example here run at X_eTaL-video's pin (dec771ee): mean's type, the half type error, redundant-lambda with --explain; lint --list: 35 lints, groups complexity 1, correctness 5, deprecated 1, pedantic 11, style 7, suspicious 10.
Episode 11 ends with a preview of episode 12 (eager and lazy, the ~ parameter, w_ith< binding it): AL #32, 12/09; no forward link until it's live.
Lead image: block-roller-checklist (Mike), green screen keyed out. TODO: follow the lesson as it is written (its scenes, examples and order); video_url, video_title, the Video row; the episode 12 preview. -->

<img src="{{ '/assets/images/posts/block-roller-checklist.webp' | relative_url }}" class="post-marker no-invert" alt="An ink roller beside a clipboard holding a code review checklist: correctness, complexity and pedantic ticked; suspicious, style, deprecated and idiomatic not yet" style="width: 205px;">

Episode 11 of my video series on array programming is about checking a program before it runs. Episode 10 ended with a preview: a type error found before anything ran, and a lint that found a simpler way to write a lambda. This episode is the whole story: what `xetal type` infers, what a type error tells you, and what `xetal lint` finds, explains and fixes.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the episode 11 video |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video) |
| **Related posts** | [Pipelines and Function Composition](/2026/12/07/array-languages-xetal-video-pipelines/), [Functions as Values](/2026/12/04/array-languages-xetal-video-functions/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Types, inferred

X_eTaL has static types, but you rarely write one. `xetal type` works out the type of every function from how it is used. The mean from episode 10 takes integers and gives a float, because dividing does:

```xetal
ᵘm̲ean ← ['+ r̲/ ÷ t̲ally]
ᵘm̲ean 1 2 3 4                                      ⍝ 2.5
```

```
$ xetal type mean.xtl
u:m_ean : Int -> Float
```

TODO: the episode's other types (as the lesson shows them).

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

Sometimes the code is meant. A comment allows a lint for the line below it, here a global that changes:

```xetal
⍝ lint: allow global-mutable
n! ← 0
```

TODO: the rest of the episode as the lesson is written.

## In short, and next time

- `xetal type` infers every function's type; you rarely write one.
- A type error is found before the program runs, with its place, what was expected and what was found.
- `xetal lint` finds code that works but could be better, in six groups; `--explain` says why, `--fix` rewrites it, and `# lint: allow` keeps it where it is meant.

TODO: the episode 12 preview (eager by default, the `~` lazy parameter, a macro that binds `it`), each example as the lesson runs it.
