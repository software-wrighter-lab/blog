---
layout: post
title: "Programming Language Tools #1: X_eTaL Tools --- Check, Test, Format, Print, Edit, Debug, Explore, Find"
categories: [programming-languages, tools]
tags: [xetal, x-etal, tooling, testing, doc-tests, editors, emacs, vscode, language-server, type-checker, linter, debugger, reverse-debugging, expression-explorer, idioms, formatter, documentation, rust, clippy, rustfmt]
keywords: "X_eTaL tools, programming language tooling, xetal type, xetal lint, clippy-style linter, lint fixes, xetal fmt canonical form, xetal render, LaTeX rendering, xetal doc cross-reference, xetal debug, Debug Adapter Protocol, step back, reverse continue, xetal explore, expression explorer, X_eTaL Idiom Finder, idioms catalog, doc tests, golden tests, xetal test, xetalunit, code coverage, xetal edit, Emacs xetal-mode, Org Babel, VS Code extension, language server, LSP, JetBrains, Zed, Hoogle-like type search, package manager, Programming Language Tools series"
abstract: "First in a new series, Programming Language Tools: the tools a language needs beyond its compiler, starting with X_eTaL's. Check: the type checker and a clippy-style linter with fixes. Test: doc tests, assertions and golden baselines. Format: one canonical form. Print: the decorated form, LaTeX and boxed arrays. Edit: a terminal editor, the REPL, Emacs, VS Code and the browser. Debug: breakpoints, an array viewer and stepping backward. Explore: every part of an expression with its value, as you type. Find: a cross-reference with search by type, an idioms catalog, and an Idiom Finder just started. Then what comes next: unit tests, coverage, a language server and more editors."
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
2026-12-04 Mike: Find opens with the cross-reference; testing tools (doc tests in a Test section; xetalunit and code coverage, planned, under What comes next); research other tools (LSP, DAP, Emacs, IDE plugins). Sources added: X_eTaL components/*/Cargo.toml descriptions, docs/plan.md Sagas 33 (unit tests), 44 (editors), 46 (desktop app), 47 (library development, done), docs/editors-plan.md, docs/emacs/*.el, docs/notebook.md, docs/vendoring.md, X_eTaL-libraries libs/Check. Code coverage: planned per Mike, not yet in X_eTaL's docs. Mike wrote "xtlunit"; the plan names it xetalunit.
X_eTaL-idiom-finder is one commit with an empty README (Mike, 2026-12-03: just starting; no try-it link).
"Print" read as printing the program (render, LaTeX, boxed arrays, diagrams, the doc site); confirm with Mike.
Date: 2026-12-11 (a Friday) is a placeholder, not planned with Mike. -->

<img src="{{ '/assets/images/posts/block-tools-future.webp' | relative_url }}" class="post-marker no-invert" alt="A block print of a home workshop: a red rolling tool chest, wrenches and pliers on a yellow pegboard, a workbench with a vise, a stool, a sleeping black and white cat, and posters reading Good Tools Brighter Days and A Better Tomorrow" style="width: 220px;">

A language is more than its compiler. What makes one pleasant to use, or not, is mostly the tools around it: what checks the code, what lays it out, what shows it, and what helps when it goes wrong. Rust shows how much that matters, with `cargo`, `clippy`, `rustfmt`, `rustdoc` and rust-analyzer.

This new series is about those tools. It starts with X_eTaL, my array language, whose tools have grown a lot this fall: check, test, format, print, edit, debug, explore and, just started, find.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **X_eTaL** | [Repo](https://github.com/softwarewrighter/X_eTaL), [in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Docs** | [Linting](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lint.md), [Editors plan](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/editors-plan.md), [Notebooks](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/notebook.md), [Debugging](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/debugging.md), [Exploring](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/exploring.md), [Idioms](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/idioms.md) |
| **Reference** | [Every name, cross-referenced](https://softwarewrighter.github.io/X_eTaL/doc/) |
| **Testing** | [The Check library](https://github.com/softwarewrighter/X_eTaL-libraries/tree/main/libs/Check) |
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

## Test

The checker and the linter look at code without running it. Tests run it, and X_eTaL has three kinds today.

**Doc tests.** A doc comment can carry an example, a `## >>` line, with what it prints below it, and `xetal doc --test` runs every one and compares, as `cargo test` runs Rust's doc tests. The documentation's examples can't go stale, because a wrong one fails:

```
## u:m_ean v: the arithmetic mean of a list.
## >> u:m_ean 1 2 3 4
## 2.5
u:m_ean := { v -> ('+ r_/ v) / t_ally v }
```

```
doc tests in mean.xtl: 1 example
(file) >> u:m_ean 1 2 3 4 ... ok
doc test result: ok. 1 passed; 0 failed
```

Change the `2.5` to `2.6`, and it reports the expected and the actual output, `error[doc-test-failed]`, and a failing exit status.

**Assertions.** The [Check library](https://github.com/softwarewrighter/X_eTaL-libraries/tree/main/libs/Check) in X_eTaL-libraries has assertions that report as text, for tests and for teaching, and a macro for table-driven checks, each named by its own source.

**Golden baselines.** X_eTaL's own test suite and the libraries in X_eTaL-libraries check programs against recorded output and types: run a program, compare what it prints, and fail on any difference. The language's spec is a set of such cases, so a change in behavior shows up as a diff.

What X_eTaL doesn't have yet is a unit test runner of its own. That is planned; see [what comes next](#what-comes-next).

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

Results can be printed boxed, as APL2's DISPLAY drew them, with `--box`, or in plain ASCII with `--ascii` for terminals without box characters. `xetal diagram` draws one line of a program as an SVG, with callouts anchored to its parts, for slides and posters. And `xetal doc --out` prints a whole program or library as a documentation site, as `rustdoc` does; it is also a cross-reference, under Find.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Edit

X_eTaL's source is ASCII, so any editor can edit it. These make it pleasant:

- **`xetal edit FILE`**, an editor in the terminal: the ASCII on the left, the drawn form on the right as you type, the types below, and keys to save and run.
- **The REPL**, `xetal repl`, whose line editor draws the line as you type it, with history.
- **Emacs**: `xetal-mode` colors the same classes the renderer does and, while the file keeps its ASCII, shows `:=`, `->`, `_l` and `_r` as their glyphs and draws function names underlined, showing the one under the cursor as typed. Org Babel runs X_eTaL source blocks, in sessions, for literate documents.
- **VS Code**: an extension, for now for debugging (below).
- **The live demo**: the [browser editor](https://softwarewrighter.github.io/X_eTaL/) shows the typed and drawn forms side by side, with completion, types as you edit, a notebook view that puts each result under the statement that printed it, and a library development view: a library and a program that uses it, edited and checked together, so a library can be written and tried at once.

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

Finding starts with the cross-reference. `xetal doc` builds a model of a program and everything it imports: every name linked to what it names (one of the program's own items, an import, a system macro or a built-in), and every item to the places it is used. `--out` writes that model as a static site, with each file's source drawn and every name a link, so reading code means following links; `--json` gives the same model to other tools. Its search finds an item by name or, as Haskell's Hoogle does, by type. The [reference site](https://softwarewrighter.github.io/X_eTaL/doc/) for X_eTaL's built-ins and demos is built this way.

The hardest part of an array language is often not writing an expression but knowing which one to write. APL programmers have long kept idiom lists for that: a short expression for each everyday job. X_eTaL has one too, [its idioms catalog](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/idioms.md), set beside five mainstream languages and the array languages X_eTaL descends from, and every X_eTaL entry in it is run by the test suite.

A list only helps if you know what to look for. The [X_eTaL Idiom Finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder) is a web application I've just started, to search for idioms by what they do and run them on the spot. There is nothing to try yet; a future post in this series will show it.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What comes next

I'm refining the earlier tools before going much further with new ones. After that, these are planned:

- **`xetal test` and xetalunit**: unit tests in the manner of JUnit, as sw-MLPL's mlplunit has them. A test is a definition tagged `## @test` in a `tests/` directory, with `@expect error[code]`, `@skip` and `@tag name`; `xetal test` runs each in its own session and reports as `cargo test` does, with JUnit XML for CI. The assertions become a standard library, and xetalunit, in X_eTaL-libraries, adds fixtures and parameterized cases.
- **Code coverage**: which parts of a program its tests ran.
- **`xetal lsp`**, a language server beside `xetal dap`, built from what exists: diagnostics from the checker and the linter, quick fixes from `lint --fix`, hover with types and docs, completion, go to definition and references from the `xetal doc` model, formatting from `xetal fmt`, and the drawn form as inlay hints.
- **Editors as clients of both servers**: Emacs (eglot and dape), JetBrains IDEs such as IntelliJ IDEA and RustRover (through LSP4IJ, then perhaps a plugin of its own), a Zed extension, and the VS Code extension gaining the language server, so one install edits and debugs.
- **A desktop app**: the live demo in a window of its own, with the computer's files in place of the browser's storage.
- **A pretty printer** that lays out long programs, and a **cross-reference for a whole project** rather than a program and its imports.
- **Maybe a crates-like system for dependencies**. Today each repository that uses X_eTaL pins one known-good commit and builds that.

Each will get a post here as it grows.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

Building these tools has been one of the best tests of the language: each one reads every part of it, and building them has turned up things to fix. Future posts in this series will go deeper, one tool at a time.
