---
layout: post
title: "Programming Language Tools #1: X_eTaL Tools --- Check, Debug, Explore, Find, Format, Print"
categories: [programming-languages, tools]
tags: [xetal, x-etal, tooling, type-checker, linter, debugger, reverse-debugging, expression-explorer, idioms, formatter, documentation, rust, clippy, rustfmt]
keywords: "X_eTaL tools, programming language tooling, xetal type, xetal lint, clippy-style linter, lint fixes, xetal fmt canonical form, xetal render, LaTeX rendering, xetal doc cross-reference, xetal debug, Debug Adapter Protocol, step back, reverse continue, xetal explore, expression explorer, X_eTaL Idiom Finder, idioms catalog, package manager, Programming Language Tools series"
abstract: "First in a new series, Programming Language Tools: the tools a language needs beyond its compiler, starting with X_eTaL's. Check: the type checker and a clippy-style linter with fixes. Format: one canonical form. Print: the decorated form, LaTeX, boxed arrays and a documentation site that cross-references every name. Debug: breakpoints, an array viewer and stepping backward, in an editor, the terminal or the browser. Explore: every part of an expression with its value, as you type. Find: an Idiom Finder, just started. And what comes next."
series: "Programming Language Tools"
series_part: 1
date: 2026-12-11 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-idiom-finder"
    title: "X_eTaL-idiom-finder"
---

<!-- DRAFT (2026-12-04), Mike asked: "start a new draft, in a new series "Programming Language Tools" with the subject "X_eTaL tools: check, debug, explore, find, format, print"", lead image block-tools-future.jpg.
Facts from X_eTaL at 0afb0f85 (2026-12-03): `xetal --help`, `xetal lint --list` (36 lints: 11 pedantic, 10 suspicious, 7 style, 5 correctness, 1 complexity, 1 deprecated), docs/lint.md, docs/debugging.md, docs/exploring.md, docs/idioms.md; every example run with target/release/xetal.
X_eTaL-idiom-finder is one commit with an empty README (Mike, 2026-12-03: just starting; no try-it link).
"Print" read as printing the program (render, LaTeX, boxed arrays, the doc site); confirm with Mike.
Date: 2026-12-11 (a Friday) is a placeholder, not planned with Mike. -->

<img src="{{ '/assets/images/posts/block-tools-future.webp' | relative_url }}" class="post-marker no-invert" alt="A block print of a home workshop: a red rolling tool chest, wrenches and pliers on a yellow pegboard, a workbench with a vise, a stool, a sleeping black and white cat, and posters reading Good Tools Brighter Days and A Better Tomorrow" style="width: 220px;">

A language is more than its compiler. What makes one pleasant to use, or not, is mostly the tools around it: what checks the code, what lays it out, what shows it, and what helps when it goes wrong. Rust shows how much that matters, with `cargo`, `clippy`, `rustfmt`, `rustdoc` and rust-analyzer.

This new series is about those tools. It starts with X_eTaL, my array language, whose tools have grown a lot this fall: check, format, print, debug, explore and, just started, find.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **X_eTaL** | [Repo](https://github.com/softwarewrighter/X_eTaL), [in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Docs** | [Linting](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lint.md), [Debugging](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/debugging.md), [Exploring](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/exploring.md), [Idioms](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/idioms.md) |
| **Reference** | [Every name, cross-referenced](https://softwarewrighter.github.io/X_eTaL/doc/) |
| **Idiom Finder** | [X_eTaL-idiom-finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder), just started |
| **Related posts** | [X_eTaL's Tools, Built, Planned and Wanted](/2026/10/27/array-languages-xetal-tooling/), [Small Comforts, X_eTaL's Ergonomics](/2026/10/26/array-languages-xetal-ergonomics/) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Then and now

In October, [Array Languages #19](/2026/10/27/array-languages-xetal-tooling/) measured X_eTaL's tools against Rust's: what was built, what was planned, and what was still wanted. A debugger that could step backward was on the wanted list. It exists now, and so does an expression explorer that wasn't on any list. The rest of this post goes through the tools one verb at a time, each with the command that does it. They all read the same plain-ASCII source and print deterministic text, so they work as well for a coding agent as for me.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Check

The first check is the type checker. It runs before any program does, and `xetal type` shows what it inferred for each top-level name:

```xetal
⍝ the mean of a list
ᵘm̲ean ← { v → ('+ r̲/ v) ÷ t̲ally v }
scores ← 3 1 4 1 5 9 2 6
ᵘm̲ean scores                                       ⍝ 3.875
```

```
u:m_ean : Int -> Float
scores : Int
```

The second is `xetal lint`, built after Rust's clippy: 36 named lints in groups (correctness, suspicious, style, complexity, pedantic, deprecated), each with a default level that a flag or a `# lint:` comment can change. Here is a small file with three things wrong with it:

```xetal
ᵘs̲um ← { v → '+ r̲/ v }
ᵘl̲og ← { x → _ ← p̲rint! x◆ x }
Total! ← 0
```

```
warning[missing-bang]: function `u:l_og` calls `p_rint!`, an effect,
    but its name has no `!`: write `u:l_og!`
warning[global-mutable]: `Total!` is a global that changes: keep the state
    in a function, or `# lint: allow global-mutable` where a global is the point
warning[mutable-constant]: `Total!` is mutable but named like a constant: write `total!`
```

`xetal lint --explain missing-bang` says what a lint checks, why, and gives an example. `xetal lint --fix` makes the fixes that are sure, here renaming `ᵘl̲og`{:.language-xetal} to `ᵘl̲og!`{:.language-xetal} and `Total!` to `total!`, and reports what is left: the global, which is a choice only I can make. `--format json` gives one finding a line, for editors.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Format

`xetal fmt` prints a program's canonical form: every application in parentheses, so there is no doubt about how it groups. X_eTaL reads right to left with no precedence, and the canonical form spells that out:

```
u:m_ean := { v -> (('+ r_/ v) / (t_ally v)) }
scores := 3 1 4 1 5 9 2 6
(u:m_ean scores)
```

That is the form to check against when a line doesn't do what it seems to, and the form tools compare. It is not the form for reading, which is the next verb.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Print

X_eTaL is typed in ASCII and read as typography: `u:m_ean` is drawn `ᵘm̲ean`{:.language-xetal}, `_r` is `⍵`, `:=` is `←`. `xetal render` prints that drawn form, the one every code block on this blog shows, colored by a small highlighter. The same command prints it as LaTeX with `--latex`, for papers, and `--raw` turns drawn text back into ASCII.

Results can be printed boxed, as APL2's DISPLAY drew them, with `--box`, or in plain ASCII with `--ascii` for terminals without box characters. `xetal diagram` draws one line of a program as an SVG, with callouts anchored to its parts, for slides and posters.

`xetal doc` prints a whole program or library as a documentation site, as `rustdoc` does: every item, what it imports, and the system macros, each name linked to where it is defined, with search. The [reference site](https://softwarewrighter.github.io/X_eTaL/doc/) is built that way. `xetal doc --test` runs the examples in the documentation, so they can't go stale.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Debug

X_eTaL's debugger has three faces, all on one engine:

- `xetal dap` serves the Debug Adapter Protocol, so VS Code, Emacs (dape) and Neovim (nvim-dap) can debug X_eTaL as they debug any language.
- `xetal debug FILE` is a debugger in the terminal: the source with the stop and the breakpoints, the stack, the variables, watches and an array viewer.
- The [live demo](https://softwarewrighter.github.io/X_eTaL/) has a Debug button, with the source drawn and colored.

Breakpoints can have a condition or a hit count. The array viewer shows a matrix as a grid, and a larger array a slice or a cube at a time. And it steps backward: Step Back and Reverse Continue run the program back to where a value went wrong, instead of starting over.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Explore

An array expression does a lot in one line, and a debugger steps through it too coarsely to see why. The expression explorer shows it all at once: the expression typed as written beside its drawn form, run again whenever typing pauses, and every part listed with the value it had. Point at a part, with the mouse or the cursor, and it is marked in both forms, with its value, type and how many times it ran; choose a value, and it goes to the expression that made it. A tree view draws trains by their shape: fork, atop and hook.

It landed on December 2, as `xetal explore` in the terminal and as an Explore mode in the live demo, and it is still being developed.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Find

The hardest part of an array language is often not writing an expression but knowing which one to write. APL programmers have long kept idiom lists for that: a short expression for each everyday job. X_eTaL has one too, [its idioms catalog](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/idioms.md), set beside five mainstream languages and the array languages X_eTaL descends from, and every X_eTaL entry in it is run by the test suite.

A list only helps if you know what to look for. The [X_eTaL Idiom Finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder) is a web application I've just started, to search for idioms by what they do and run them on the spot. There is nothing to try yet; a future post in this series will show it.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What comes next

Some tools are here but not in the six verbs: `xetal edit`, an editor in the terminal with the ASCII on the left, the drawn form on the right and the types below; an Emacs mode and a VS Code extension; and the REPL.

Others are still to come, or to refine. I'm refining the earlier tools before going much further with new ones, and after that the list includes a pretty printer that lays out long programs, a cross-reference for a whole project rather than one program, and maybe a crates-like system for dependencies. Each will get a post here as it grows.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

Building these tools has been one of the best tests of the language: each one reads every part of it, and building them has turned up things to fix. Future posts in this series will go deeper, one tool at a time.
