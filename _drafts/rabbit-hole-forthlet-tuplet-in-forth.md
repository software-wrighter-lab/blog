---
layout: post
title: "Rabbit-hole #10: Forthlet --- Tuplet, a 2D Tuple Language, Lowered to Forth"
categories: [programming-languages, forth]
tags: [rabbit-hole, forth, forthlet, tuplet, programming-languages, 2d-syntax, tuples, stack-effects, inline-forth, macros, metaprogramming, code-generation, glyphs, espanso, webassembly, rust, language-design]
keywords: "Forthlet, Tuplet, 2D source code, glyph source, tuple-first language, stack effect, minted verbs, rails, inline Forth, gen do, PL/SW GEN DO, lowering to Forth, Forth dictionary, token-threaded VM, Forth-in-Forth, Rust, macros, compile-time code generation, Fold, Enum, hygiene, live demo, WebAssembly"
abstract: "Tenth in the rabbit-hole series, and back to Forth. Tuplet, my 2D tuple-first language, now has a new home: Forthlet, an implementation written in Forth, running on a small Forth of its own. A Tuplet signature that maps a tuple to a tuple is also a Forth stack effect, so a minted verb can become a Forth word, and Tuplet source can drop into Forth where it needs to. What runs today, what is designed and lowered by hand, and how you write 2D source: a line at the prompt, or a screen in an editor, now live in the browser."
series: "Down the Rabbit-Hole"
series_part: 10
date: 2026-12-12 00:15:00 -0800
repo_urls:
  - url: "https://github.com/sw-vibe-coding/forthlet"
    title: "Forthlet"
  - url: "https://github.com/sw-vibe-coding/tuplet-rs"
    title: "tuplet-rs"
---

<!-- DRAFT (2026-12-10), Mike: "a new draft, to possibly publish in a day or two" on Forthlet. Series: Down the Rabbit-Hole
     (Mike, 2026-12-10; #2-#5 are Forth). Checked against sw-vibe-coding/forthlet at bced84f (2026-12-10 19:56): new syntax
     (2D glyph source) yes; tuples: tuple-first by design, the Forth parser reads tuple variables, the tuple word set is a pending
     step (23); inline Forth: designed, in examples, and run in the live demo lowered by hand (steps 13-14 pending); lowering to
     Forth: the Stages demo lowers macro output with EXPAND, and compiling a verb from its own 2D source is step 12, in progress
     (uncommitted src/compiler.fth). scripts/test.sh: 115 PASS. Re-checked 2026-12-11 at d8e484f: step 12 done (71e7f9e, Power compiles from its 2D source in Forth), step 13 done (214f739, the browser 2D editor, Ctrl-Enter; the remainder is step 42); step 14 (gallery row kinds) in progress; inline Forth now steps 15-16, TUI 17, multi-line prompt 18, Emacs 38; scripts/test.sh 121 PASS, 0 FAIL. The editor figure is a capture of the live demo (2026-12-11): Ctrl-Enter gave 1024 from the call row and Power(3, 4) 81; after x to + and seed 1 to 0, Power(3, 4) gave 12 (checked). The Power SVGs are the repo's README images. Tuplet is not new:
     Saw #8 and Bucket List #3 (April) introduced it, on OCaml; Forthlet is the new implementation. Reva Forth's author is named
     in the repo's acknowledgements; not here without Mike's go. Not embedded any more (Mike): started on COR24, now a Rust-hosted Forth for the Linux, macOS, Windows CLI and WASM. Lead image: Mike's block-forth-to-the-forth.jpg (Dropbox,
     2026-12-10). Intro from Mike's words (2026-12-10): earliest languages, COR24, Reva, Forthlet is tuplet-rs in Forth, the unpublished inspiration (not named), the five goals. Defining words (2026-12-10): from Mike's exchange with the forthlet agent, the editor steps (browser, Emacs, TUI, multi-line prompt) to be added after step 12; written as plans. Closing waits on how far the repo gets before publishing (Mike, 2026-12-10: publish in a day or two with as much implemented and demonstrable as possible; a follow-on post closes it out). Before publishing: re-check forthlet (steps 12-15, the 2D editor) and update every status sentence. Closing: Mike's (2026-12-10), reworded; may grow with what the repo shows by publishing. Mike: TODO, check the date. -->

<img src="{{ '/assets/images/posts/block-forth-to-the-forth.webp' | relative_url }}" class="post-marker no-invert" alt="A machine room at night: a glowing cube of Forth words (IF, ELSE, THEN, DO, LOOP, DUP, SWAP, DROP) wired by streams of light to floating blocks labeled OVER, CREATE, VARIABLE and @, among old terminals and vacuum tubes" style="width: 205px;">

A few of the earliest programming languages still interest me more than most: assemblers, Lisp, APL and Forth. They take very different approaches, yet each does a lot with very little, which is why they still suit limited hardware such as microcontrollers, FPGAs and GPU compute nodes. What I keep exploring is how they can be used, or improved upon, today. For Forth, that began with the COR24 emulator and development board, and more recently with moving Reva Forth beyond 32-bit Windows. I've also used Forth to implement other languages, and **Forthlet** is my latest language experiment: Tuplet, which [tuplet-rs](https://github.com/sw-vibe-coding/tuplet-rs) implements in Rust, implemented in Forth instead.

<!--more-->

Tuplet is the 2D language I introduced in [Saw #8](/2026/04/26/saw-tuplet-smalltalk-forth-from-forth/) and [Bucket List #3](/2026/04/30/bucket-list-3d-source-new-languages-visible-compilers/): source you draw as well as type, where a verb is minted on an anchor row and its branches run down a rail beside it, and where tuples, not single values, are the main unit. It was inspired by an unpublished language that someone else is developing. They described enough of it to make me want to explore parsing a new kind of syntax; Tuplet is that exploration, and it doesn't try to compete with their language.

Forthlet has six goals:

- **Implemented in Forth:** the lexer, parser, checker and runtime are Forth.
- **Tuples as a first-class datatype**, not just multiple return values.
- **Interoperates with Forth:** Tuplet source can drop into Forth inline.
- **Lowers to Forth:** every definition becomes ordinary Forth words.
- **Metaprogramming:** macros that run Forthlet code at compile time to generate Forthlet code.
- **Self-hosting:** once bootstrapped, Forthlet builds itself.

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Live demo** | [Forthlet in your browser](https://sw-vibe-coding.github.io/forthlet/) |
| **Code** | [forthlet](https://github.com/sw-vibe-coding/forthlet), [tuplet-rs](https://github.com/sw-vibe-coding/tuplet-rs) (Tuplet in Rust) |
| **Docs** | [Language reference](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/language-reference.md), [macros](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/macros.md), [the plan](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/forth-first-plan.md) |
| **Related posts** | [Saw #8: Tuplet](/2026/04/26/saw-tuplet-smalltalk-forth-from-forth/), [Embedded #3: How Much of Forth Can Be Forth?](/2026/04/20/embedded-forth-self-hosting-spectrum/), [Embedded #4: forth-from-forth](/2026/10/24/embedded-forth-from-forth/), [Saw #16: Reva Forth in Rust](/2026/10/25/saw-reva-fork-cosy/) |
| **The series** | [Down the Rabbit-Hole: every post](/series/#down-the-rabbit-hole) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A signature is a stack effect

Here is the whole of `Power`, as Tuplet source:

<figure class="zoomable">
<img src="{{ '/assets/images/posts/forthlet-power-light.svg' | relative_url }}" class="theme-light-only no-invert" alt="The Power definition in 2D Tuplet source: the anchor row mints Power with signature n of type integer, e of type integer, mapping to p of type integer; a rail on the right holds the rows 1, loop e times iff e is positive, and n multiply">
<img src="{{ '/assets/images/posts/forthlet-power-dark.svg' | relative_url }}" class="theme-dark-only no-invert" alt="The Power definition in 2D Tuplet source, on a dark background">
</figure>

`▪` mints the verb. `⎛nːℤ eːℤ⎠ ───‣ ⎛pːℤ⎠` maps an input tuple, two integers, to an output tuple, one integer. The rail, from `╭` to `╰`, holds the body: the output starts at 1; the loop runs `e` times, only if `e` is positive (a precondition, checked on entry); and each time, `n ❪×❫⟶` multiplies the output by `n`.

That mapping is also a Forth stack effect: `( n e -- p )`. That is the idea Forthlet is built on. A tuple's values live on the data stack, a minted verb is a dictionary entry, and when Tuplet needs something it doesn't have, it can drop into Forth.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Tuples first

Tuplet doesn't stop at multiple return values. A tuple can have named fields and a position for each, and a tuple variable names a tuple while staying unboxed: it is a verb with no inputs and a tuple of outputs. The `₂` marks how many values it contributes, so you can see it at a glance:

```
▪coord₂ ───‣ ⎛x y⎠
 coord₂ ⟵ 3 , 9
a , b ⟵ coord₂
```

`coord₂` is set to 3 and 9, then destructured into `a` and `b`. Every expression has an arity the checker knows, so assigning a two-value result to one name is an error. Forthlet's parser, written in Forth, reads tuple variables, their assignments and destructuring today; the tuple word set that operates on them is a later step in the plan.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Forth inside Tuplet
{: .pos-left}

A verb can be minted with Forth as its body. The signature is the contract: inputs are pushed in signature order, and outputs are taken in signature order.

```
▪ Square ⎛xːℤ⎠ ───‣ ⎛yːℤ⎠  ⟵  forth ⟦ DUP * ⟧
```

`Square` lowers to `: Square ( x -- y ) DUP * ;`, and the checker still rejects `Square(7, 8)`, because the shape comes from the signature, not from the Forth. Longer Forth goes in a `gen do` block, after [PL/SW](https://github.com/sw-embed/sw-cor24-plsw)'s `GEN DO` (inline assembly, as in C or PL/M), where `{name}` fetches a named slot so the Forth doesn't need to know the stack order.

<div class="aside-box outdent-right wide" markdown="1">

**The Collatz sequence** --- Start from a positive whole number. If it is even, halve it; if it is odd, triple it and add 1. Repeat until you reach 1. Every number tried so far gets there, but nobody has proved that every number does. 27 takes 111 steps, climbing as high as 9232 on the way.

</div>

For example, `Collatz` counts the steps to 1. Here one step is Forth, and Tuplet keeps the loop, the guard (`n` must be positive) and the count:

```
                                            ╭
                                            ┊ 0 ⟶                    iff n > 0
                                            ┊ loop while n ≠ 1
     ▪ Collatz ⎛nːℤ⎠ ───‣ ⎛stepsːℤ⎠  ⟵      ┊    n ⟵ gen do
                                            ┊           "{n} 2 MOD IF {n} 3 * 1+"
                                            ┊           "ELSE {n} 2/ THEN"
                                            ┊         end
                                            ┊    1 ❪+❫⟶
                                            ╰
```

Inline Forth also fits in the middle of an ordinary body. This is `Power` again, with its multiply written in Forth:

<figure class="zoomable">
<img src="{{ '/assets/images/posts/forthlet-power-inline-forth-light.svg' | relative_url }}" class="theme-light-only no-invert" alt="The Power definition again, with the multiply row written as inline Forth: forth, then between white square brackets, the slot n and a Forth multiply">
<img src="{{ '/assets/images/posts/forthlet-power-inline-forth-dark.svg' | relative_url }}" class="theme-dark-only no-invert" alt="The Power definition with inline Forth, on a dark background">
</figure>

This part is designed, not built yet: inline Forth is among the plan's next steps. The live demo's "Hybrid" page runs these examples lowered by hand, the way the compiler will lower them. `Collatz` of 27 takes 111 steps:

```forth
VARIABLE N
: COLLATZ ( n -- steps )
  N !  N @ 1 < IF ." error: precondition failed: n > 0" CR 0 EXIT THEN
  0 BEGIN N @ 1 <> WHILE
    N @ 2 MOD IF N @ 3 * 1+      \ "{n} 2 MOD IF {n} 3 * 1+"
    ELSE N @ 2/ THEN             \ "ELSE {n} 2/ THEN"
    N !                          \ n ⟵ gen do ... end
    1+                           \ 1 ❪+❫⟶ counts the step
  REPEAT ;
27 COLLATZ .                     \ 111
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## From source to compiled code

Every definition goes through four stages, and the live demo's Stages page shows each one for a macro. A macro is a verb whose name ends in `?`, run at compile time, which takes syntax and gives code. `Fold?` makes a folding verb with its operator inlined; the second call passes inline Forth as the operator:

```
Fold? Total + 0
Fold? Squares ⟦ DUP * + ⟧ 0
```

(1) is that source. (2), the expansion, is ordinary 2D Tuplet, one definition per call, with the macro's own loop variable renamed so it can't clash with yours (hygiene). (3) is the Forth it lowers to, and (4) the threaded code in the dictionary:

```
(3) Lowered
: TOTAL ( a n -- r ) 0 SWAP 0 ?DO OVER I CELLS + @ + LOOP SWAP DROP ;
: SQUARES ( a n -- r ) 0 SWAP 0 ?DO OVER I CELLS + @ DUP * + LOOP SWAP DROP ;

(4) Compiled
: TOTAL LIT 0 SWAP LIT 0 (?DO) 36 OVER I CELLS + @ + (LOOP) -28 SWAP DROP ;
: SQUARES LIT 0 SWAP LIT 0 (?DO) 44 OVER I CELLS + @ DUP * + (LOOP) -36 SWAP DROP ;
```

Over 3 1 4 1 5, `TOTAL` gives 14 and `SQUARES` 52. Today, (1) and (2) are written by hand, and Forth produces (3) with `EXPAND` and (4) with `SEE`. The macro steps will make (2) from (1). The live demo has two more macro pages: `Enum?`, which generates constants, a count, a successor and a printer from a list of names (a traffic light, days of the week, rock paper scissors), and `Fold?` with a family of folds.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Forth all the way down

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/block-escher-forths.webp' | relative_url }}" class="no-invert" alt="An Escher-like drawing of staircases and corridors spiraling inward, around the word FORTH repeated in smaller and smaller rings toward the center">
</figure>

The goal is that the lexer, parser, registry, checker and runtime are Forth, not scripts that print expected output, and Forthlet's Forth is its own:

- **A small VM in Rust**: 32-bit cells, token threading, 73 primitives. Forthlet started on the COR24, an embedded CPU (the `cor24-v0.1` tag), but it isn't embedded any more: it is a hosted Forth, for a command line on Linux, macOS and Windows, and for WebAssembly in the browser. Its host crates and number handling came from [reva-fork](https://github.com/softwarewrighter/reva-fork), my Rust port of Reva Forth ([Saw #16](/2026/10/25/saw-reva-fork-cosy/)).
- **A kernel that Forth cross-compiles from Forth source**, then the Forth-in-Forth layers of [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth) ([Embedded #3](/2026/04/20/embedded-forth-self-hosting-spectrum/), [Embedded #4](/2026/10/24/embedded-forth-from-forth/)) loaded on top, to a working REPL. The live demo's last page rebuilds the kernel from its Forth source in your browser.
- **Tuplet in Forth:** the lexer fills token records with row and column; the registry mints real Forth words with `CREATE … DOES>`; and the 2D parser reads mint definitions, tuple rows and rails from `.flt` files, and reports an error by row and column. 121 tests pass.
- **One core, two front ends:** the `forthlet` command and the WebAssembly live demo share it.

`Power` now compiles from its own 2D source, in Forth: the rail's rows (a seed, a loop, a flow, a guard) are lowered to Forth text, which is either compiled or printed as stage (3). Next, the editor learns the other row kinds the gallery uses, so it compiles more than Power; then come inline Forth, the checker, the tuple word set and the macros. Later, the plan is for Forthlet to be written in Forthlet.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Writing 2D source: a line, or a screen

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/forthlet-2d-editor-power.webp' | relative_url }}" alt="The Forthlet live demo: the 2D editor above, holding Power's 2D source and a call row, Power(2, 10); below, the terminal after Ctrl-Enter, showing the Forth that Power lowered to, its compiled threaded code, 1024 from the call row, and 81 from Power(3, 4) typed at the prompt">
<figcaption>The live demo's 2D editor: Ctrl-Enter compiles Power from its 2D source; the terminal shows the Forth it lowered to, the compiled code, and the calls.</figcaption>
</figure>

At a classic Forth prompt, the unit you type is a line: `: SQ DUP * ;` is compiled when you press Enter, and `SQ` works on the next line. But classic Forth had a 2D unit too: the block, or screen, a 16 by 64 grid you edited in a screen editor and then `LOAD`ed. Forthlet works the same way:

- **The prompt** is for calling words (`Power(2, 10)`), running plain Forth, and one-row definitions, which fit on a line.
- **A 2D editor** is for definitions with rails: in the browser, in Emacs, or in a terminal UI. One key (Ctrl-Enter, or C-c C-c in Emacs) sends the definition to the same Forth the prompt talks to, where it is lexed, parsed and compiled, and the new verb can be called from the prompt at once. A parse error puts the cursor on its row and column.

The browser's 2D editor works now, in the [live demo](https://sw-vibe-coding.github.io/forthlet/). The 2D compiler is Forth, running inside the VM, and the browser runs that VM as WebAssembly, so the editor needed only a place to type. Press Ctrl-Enter, and Power compiles from its 2D source: the terminal shows the Forth it lowered to and the compiled code, and its call row prints 1024. Then call it at the prompt: `Power(3, 4)` gives 81. Its demo script walks on from there: break a rail and the error moves the cursor to the cell; fix it, change `×` to `+`, compile again, and `Power(3, 4)` gives 12. Glyphs are typed with aliases, and Enter on a rail row starts the next row on the rail. Still planned: an Emacs mode that runs `forthlet` in a buffer and sends a definition or a region to it; a terminal UI with an editor pane above a REPL pane; and a plain prompt that keeps reading lines until every rail it opened is closed, so a pasted definition works.

There is one improvement on classic Forth in the design. Redefine a Forth word, and the words already compiled keep calling the old one. A call to a 2D verb goes through its registry entry, so recompiling can repoint the entry, and every caller gets the new code: fix a definition, press Ctrl-Enter, and the program you are running changes.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Typing glyphs

`⎛`, `ː`, `ℤ` and `───‣` aren't on a keyboard. Every glyph has a short alias starting with a colon, which becomes the glyph as soon as it is complete: `:mint` for `▪`, `::` for `ː`, `:Z` for `ℤ`, `:maps` for `───‣`, `:[` and `:]` for `⟦ ⟧`. The goal is input methods where you write Forthlet, and one table drives them all: the `forthlet` REPL expands aliases as you type, an Emacs mode does the same (and keeps a `.flt` file's columns where they are), and so does the live demo's input line. [Espanso](/2026/05/03/saw-espanso-kate-sharex-cor24-i2c-pluggable/) is an option for everywhere else.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

<figure class="outdent-left">
<img src="{{ '/assets/images/posts/forthlet-dragon.webp' | relative_url }}" class="no-invert" style="display: block; max-height: 240px; width: auto; margin-left: auto;" alt="The Forthlet Dragon: an iridescent green-and-gold dragon coiled against a starry spiral galaxy">
</figure>

Being a contrarian, I have gone opposite ways with two of these old languages. From APL I took the glyphs out: [X_eTaL](/series/#array-languages) is typed in plain ASCII, and only its drawn form brings a few of them back. To Forth I added glyphs: Forthlet source is typed through short aliases, drawn with glyphs, and shown with them too.

And two dimensions isn't where I want the idea to stop. I'd like to take it to three, or to N, as [Bucket List #3](/2026/04/30/bucket-list-3d-source-new-languages-visible-compilers/) began to imagine, and Forthlet could grow into the place to try it: aspects of a program, as in aspect-oriented programming, each kept in a dimension of its own, and many-dimensional source projected into 2D or 3D views that show the aspects that matter most and hide the ones you rarely need.
