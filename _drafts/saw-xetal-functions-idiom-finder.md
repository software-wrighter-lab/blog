---
layout: post
title: "Saw #22: Explaining X_eTaL Functions, and an Idiom Finder"
categories: [tools]
tags: [sharpen-the-saw, x-etal, xetal, array-languages, functions, currying, partial-application, documentation, teaching, lint, idioms]
keywords: "Sharpen the Saw, X_eTaL functions, how many arguments, one or two arguments, currying, partial application, how a line is read, functions that take functions, operand rule, all about functions, missing-left lint, X_eTaL Idiom Finder, idioms catalog, explaining a language"
abstract: "This week's saw is how X_eTaL explains its own functions. Writing the next array languages video and post showed that the docs, the videos and the blog said 'every function takes one argument', which is true of the types and misleading about what a call looks like. A new guide, All about functions, now says it the other way round, and a new lint catches one of the mistakes the old wording invites. I'm not happy with any of it yet: the guide, the video or the post. Also started: the X_eTaL Idiom Finder, a web application to find an idiom by what it does."
series: "Sharpen the Saw Sundays"
series_part: 22
date: 2026-12-06 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-idiom-finder"
    title: "X_eTaL-idiom-finder"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
books:
  - title: "The 7 Habits of Highly Effective People"
    author: "Stephen R. Covey"
    year: 1989
    url: "https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People"
---

<!-- DRAFT (2026-12-06), Mike asked: "start a saw series draft. Focus on ../../softwarewrighter/X_eTaL-idiom-finder but also recent/ongoing work in X_eTaL/docs/ md files related to function definition and application, and the pending blog post and video (see X_eTaL-videos). I am not happy with the blog post, video, or docs on X_eTaL functions, and will be working on that today". Lead image: block-large-circular-saw-blade (Mike).
Sources, as of 2026-12-06 morning: X_eTaL 417e162e (docs/all-about-functions.md 38b5f24d and 152ffef9; lint missing-left 123a1be9; docs/idioms.md still says "Every function takes one argument"); X_eTaL-video b94f93a (al-10-pipelines narrated with the redone arguments section, 7:25, not uploaded); AL #30 draft (blog drafts 0e0aa85); X_eTaL-idiom-finder a53a64a (12-06 11:35): Saga 1 steps 1-3 done (bootstrap, tooling with X_eTaL pinned 915a075, catalog: 49 idioms, 45 verified, 3 shown, 1 not applicable); step 4 statistics idioms next, then site, publish, release.
Update 2026-12-07 (Mike: publish retroactively for Sunday 12/06; link the finder's live demo, not the repo): X_eTaL main 915a0756 (PRs 200-203: 171db24a arguments go around a function; 4626d97a "one argument" exact everywhere incl. idioms.md; 65d6a199 all-about-functions rewrite from research9 + docs/function-design.md; plan steps 268-270); branch pr/operand-on-right 38d65737 (lint, not merged; post calls it "the plan"); Idiom Finder a8304e4 (102 idioms, 98 verified). The ᵘp̲ow block run at X_eTaL-video pin dec771ee. Live demo up 12/07 08:40 (finder 54d3ff4: 120 idioms, 116 verified; static catalog page, WebAssembly next); Mike: repo and live demo both in the links box, live demo in the paragraph. AL #29 corrected with an Ed. note (Mike: yes, 12/07); closing from Mike's words (12/07). The missing-left example is described from its commit, not run (no current build here). Third parties: none named. -->

<img src="{{ '/assets/images/posts/block-large-circular-saw-blade.webp' | relative_url }}" class="post-marker no-invert" alt="A huge, worn circular saw blade hanging from a hoist in a dim, cluttered machine shop" style="width: 205px;">

This week's saw is how X_eTaL explains its own functions. The next video in my array languages series, on pipelines and function composition, starts with how a function takes its arguments. Writing it, and the blog post that goes with it, showed that the language's docs, its videos and this blog had all been saying something that is true in one sense and misleading in another. That led to a new guide, a revised video, a revised post and a new lint, and I'm not yet happy with any of them. Alongside that, I've started the X_eTaL Idiom Finder.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Language** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [playground](https://softwarewrighter.github.io/X_eTaL/) |
| **The guide** | [All about functions](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/all-about-functions.md), [Designing functions](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/function-design.md), [Several arguments](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/several-arguments.md), [Idioms](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/idioms.md) |
| **Videos** | [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [episode 9, Functions as values](https://www.youtube.com/watch?v=YuRpdA3Vl_I) |
| **Related posts** | [Array Languages #29: Functions as Values](/2026/12/04/array-languages-xetal-video-functions/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **Idiom Finder** | [live demo](https://softwarewrighter.github.io/X_eTaL-idiom-finder/), [X_eTaL-idiom-finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder) (just started) |
| **The series** | [Sharpen the Saw: every post](/series/#sharpen-the-saw-sundays) |
| **"Sharpen the Saw"** | [The 7 Habits of Highly Effective People](https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People) (Stephen Covey) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## "Every function takes one argument"

X_eTaL's design says every function takes one argument, and since early November its docs have said so, next to the APL comparison: APL's functions are niladic, monadic or dyadic, often ambivalent, and X_eTaL's are not. [Array Languages #29](/2026/12/04/array-languages-xetal-video-functions/) said it too, following episode 9: "every function in X_eTaL takes one argument. Two arguments are a shortcut."

That is true of the types, and of what a call means: `10 − 3` applies minus to 10, which gives back a function, "10 minus", which is then applied to 3. It is misleading about what a call looks like. A reader sees two arguments, one on each side, and a learner told "one argument" has no way to know which side a lone value fills, or why `− 5` is refused.

## Saying it the other way round

The new guide, [All about functions](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/all-about-functions.md), starts from what you write, and keeps "one argument" for the types:

> An X_eTaL function takes one or two arguments: a right one, and sometimes a left one. A function that needs nothing takes `@`. Three or more values go together in one tuple. A two-argument function is curried: given its left argument alone it gives back a function waiting for the right one. Symbols such as `-` always take both sides, so negation is the named function `n_eg`. Lines are read from the right, with no precedence.

Then it gives the rule for reading a line in one sentence (find a function word: everything to its right is its right argument, and the one value directly to its left is its left argument), and what the lexer, parser and type checker each decide. The grouping comes from how the words look, never from definitions, so `3 n̲eg 5`{:.language-xetal} parses, and is refused only by the types. It covers each form of lambda with its type, named functions against functions held in variables, partial application ("with nothing on the left, the value fills the first parameter", so `(̲'−)̲ 10`{:.language-xetal} is "10 minus", not "minus 10"), which form to prefer, the rare forms, every error with its meaning, and the commands that show each stage: `xetal fmt`, `parse`, `core` and `type`.

A second pass added a section on the built-ins that take functions: reduce, scan, each, table, inner and power. Each takes the function first, the quoted function binds to it before anything else (`'+ r̲/`{:.language-xetal} is one function, "sum"), and what is left of the built-in's type decides what the left side means. For reduce, nothing; for each with a two-argument function, a second array of data; for table and inner, data, and required; for power, the count, not data.

## A lint for the mistake

That last point is a trap the old wording set. Give power its function and only one value, and the value becomes the count: the result is a function, still waiting for its data, where a number was meant. The type checker catches it only where the result is used as a number; `t̲ally`{:.language-xetal} of it is 1, and on a line of its own it prints `<function>`. The same goes for table or inner with one side, and each with a two-argument function and no left.

A new lint, `missing-left`, reports these, and stays quiet where a partial application is deliberate: applied at once, bound to a name, or passed to another built-in. Run over X_eTaL's own libraries and demos and the 226 sibling-repository files that type-check, it found nothing to report, which is what a new lint should find in code that already works.

## The video and the post

Episode 10, on pipelines and composition, was narrated twice yesterday: first with an arguments section that said "one argument, always", then with that section redone from the guide. It now runs 7 minutes 25 seconds. Its blog post, Array Languages #30, went through the same two passes, adding how a line is read, the operand rule and partial application.

I wasn't happy with either, or with the guide, so Sunday went into them.

## What was still wrong

Even "one or two arguments" left a trap. "Every function takes one argument" had been read as "a function's arguments all go on its right", so a function of two arguments looks as if it could be called with both on the right. It can't: a call takes at most one argument on the left of the function and exactly one on its right, and values side by side are one array, never several arguments.

```xetal
ᵘp̲ow ← { b e → b ^ e }
2 ᵘp̲ow 10                                         ⍝ 1024
(̲ᵘp̲ow 2)̲ 10                                       ⍝ 1024
(̲ᵘp̲ow 2 10)̲ 3                                     ⍝ 8 1000
```

The last line gives `ᵘp̲ow` one argument, the base `2 10`, and gets back a function waiting for the exponent: 2 and 10, each cubed.

Sunday's changes to X_eTaL's docs:

- **Where arguments go:** the guide says that a function sits between its arguments, at most one on its left and one on its right, and that a strand is one argument; it binds each stage of `ᵘp̲ow` to a name and shows what each holds and its type.
- **"One argument", said exactly, everywhere:** both halves now (a function is built of one-argument functions; a call has at most one argument on each side) in the idioms catalog's introduction, the several-arguments guide, the design decision itself (the wording only; the decision is unchanged) and the tutorial's section, now called "Where arguments go".
- **The guide, rewritten from a review of it:** the review was archived with three pages of corrections, each claim checked against the compiler. The guide now separates three layers (what is written, what it means, what is checked), six shapes of function with their types, and three kinds of order (grouping, evaluation and which parameter a value fills), drops the bare word "arity", and gains a section on composition.
- **A design guide, [Designing functions](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/function-design.md):** choosing a function's interface and its binding, curried against tuple against settings-and-data on one example, with APL, Haskell and Rust compared; every example runs.

Checking the composition section turned up an order trap: `c̲ompose` and the Combinators library's B (the Bluebird) compose in opposite orders when their functions are written as operands. The plan now has a second lint, for a function written on the wrong side of `c̲ompose` or `i̲nner`; a `t̲hen` for composition in pipeline order; and putting the birds' parameters in the order X_eTaL reads them, with every repository that uses them retested. That includes this blog, whose combinator posts will get an Ed. note when their examples change.

[Array Languages #29](/2026/12/04/array-languages-xetal-video-functions/) said "every function in X_eTaL takes one argument. Two arguments are a shortcut." It now says both halves, with an editor's note at its end; the episode 9 video keeps its original wording.

## An Idiom Finder

The idioms catalog puts how everyday things are written in X_eTaL next to five mainstream languages and the array languages it descends from. A list only helps if you know what to look for, though, so I've started the [X_eTaL Idiom Finder](https://softwarewrighter.github.io/X_eTaL-idiom-finder/): a web application to search for idioms by what they do, and run them on the spot. Explaining functions well is part of the same job: an idiom is mostly a few functions joined, and a reader has to see how they join before an idiom is worth finding.

Its first piece, built on Sunday, is the catalog: now 120 idioms, each with counterparts in up to eleven languages: APL, BQN, J, K, Uiua, Haskell, Rust, Python, JavaScript, Java and C++.

- **From X_eTaL's own docs:** the 49 idioms its idioms table and Rosetta stone show.
- **Statistics:** maximum, minimum, median and mode, beside the mean.
- **From Haskell:** 27 everyday Prelude and Data.List idioms that X_eTaL says easily: take and drop, folds, any and all, nub, takeWhile, sortOn, lookup with a default, words.
- **From the array languages:** 22 classics from the APL, J, BQN and K idiom lists, among them the unique mask, frequencies, ranks as the grade of the grade, primes from a divisor table, run lengths and the matrix product. Their APL, J, BQN, K and Uiua forms were each run in that language's own interpreter, and every one agrees with X_eTaL.
- **From programming puzzles:** 18 LeetCode and Advent of Code problems, as array-language videos solve them (Max Consecutive Ones, Richest Customer Wealth, the calorie groups of 2022's day 1), their array-language forms run the same way.

Of the 120, 116 run with a pinned X_eTaL, and regression tests check their outputs and types. Three are shown but not run, because they read or write a file or read a line. One, pattern matching, is listed as not applicable, with the reason: X_eTaL keeps to scalars, arrays and tuples. The [live demo](https://softwarewrighter.github.io/X_eTaL-idiom-finder/) is a first page: search the catalog, and see each idiom's X_eTaL, its recorded output and its counterparts. Next is running and editing idioms in the browser, on WebAssembly, so the page works out the outputs itself.

## Closing
{: .pos-center}

Covey's seventh habit is taking time to sharpen the saw instead of only sawing. This week the saw is the explanation, not the language: the language didn't change how functions work, only how it says so. The test is the same one I use for code: every example in the guides runs, and test files pin their output, their types and their refusals.

While improving documentation and demos, and making explanatory videos, I often find bugs, or opportunities for better tooling. My Sundays going forward will have plenty for me to reflect on. It's a journey.
