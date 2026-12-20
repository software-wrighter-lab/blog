---
layout: post
title: "Stack Languages #1: What Is a Stack Language?"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, postfix, reverse-polish-notation, rpn, stack, dup, drop, swap, over, stack-effect, chuck-moore, video, teaching]
keywords: "what is a stack language, Forth tutorial, postfix, reverse Polish notation, RPN, 3 4 + ., .S, DUP DROP SWAP OVER, stack effect, Chuck Moore, Forth history, COR24, COR24 Forth, Forth in the browser, stack languages video series"
abstract: "First in the Stack Languages series, a new video series beside Array Languages: what a stack language is. A stack, a pile of values, last on and first off; postfix, or reverse Polish notation, where 3 4 + puts 3 and 4 on the stack and + replaces them with 7; no parentheses, since the order of the words is the order of the work; .S to see the stack, and DUP, DROP, SWAP and OVER to rearrange it; stack effects; other stack languages in passing; Forth from 1968 on; and COR24 Forth, my Forth for a 24-bit soft CPU, which runs in the browser. Every line is run on COR24 Forth, with what it printed."
series: "Stack Languages"
series_part: 1
date: 2026-12-20 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=PvKMSWGNJXw"
video_title: "What Is a Stack Language?: Stack Languages #1"
repo_urls:
  - url: "https://github.com/sw-embed/sw-cor24-forth"
    title: "sw-cor24-forth"
  - url: "https://github.com/sw-embed/web-sw-cor24-forth"
    title: "web-sw-cor24-forth"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-19), Mike: "start a draft for the first video in the Stack Languages video series (create a new blog series Stack
     Languages) based on video-repo work recently started. use block-stacked-dishes.jpg with a transparent background".
     Written from X_eTaL-video lessons/sl-01-stacks/outline.md and docs/stack-languages-video-series-plan.md at 9e4f147 (outline only so
     far: no stages, narration or video yet). Every Forth line run with X_eTaL-video's scripts/forth.sh on sw-cor24-forth 0f89bc3
     (forth-from-forth kernel, COR24 emulator); the output is what it printed, ok included.
     The new series is just front matter (series: "Stack Languages", series_part 1); /series/ lists it once published.
     Lead image: Mike's block-stacked-dishes.jpg, green keyed out (k=3.0, soft shadows kept), 800px WebP, no-invert.
     Gutter image: Mike's block-1130-green.jpg, left of "Forth, from 1968" (pinned pos-right, stagger-2), green keyed out only where it
     reaches the edges (the console's green keys kept), edge despilled; 280px.
     Gutter image: Mike's block-cor24-violet.jpg, right of "COR24 Forth, in the browser" (stagger-0), violet keyed out where it
     reaches the edges (the blue capacitor kept), the shadow under the board despilled to gray; 320px.
     Date 12/20: Mike, the video is uploaded, "being made public later today" (PvKMSWGNJXw, unlisted until then).
     2026-12-20 recheck against the built lesson (X_eTaL-video 0545780, 21a65b3): outline unchanged; the narration matches the post. FORTH, Inc. given no year (the plan: the sources
     disagree). Other stack languages named without dates (the plan: dates unchecked).
     TODO: Mike's go, once the video is public. -->

<img src="{{ '/assets/images/posts/block-stacked-dishes.webp' | relative_url }}" class="post-marker no-invert" alt="Stacks of white dishes: a tall stack of dinner plates, a stack of bowls, cups stacked on one another, and two shorter stacks of smaller plates" style="width: 205px;">

This is the first episode of a new video series, on stack languages, beside the one on array languages. It starts at the beginning: what a stack is, how a stack language writes `3 + 4`, and the few words that move values around on the stack, all run in Forth. Then a little history, and the Forth the series starts with, COR24 Forth, which you can run in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [What Is a Stack Language?: Stack Languages #1](https://www.youtube.com/watch?v=PvKMSWGNJXw)<br>[![Video](https://img.youtube.com/vi/PvKMSWGNJXw/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=PvKMSWGNJXw) |
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-01-stacks) |
| **History** | [The Forth timeline](https://sw-embed.github.io/web-sw-cor24-forth/forth-timeline/) |
| **Related posts** | [APL, Forth and Lisp Timelines](/2026/11/12/tbt-apl-forth-lisp-timelines/), [forth-from-forth, a Forth Kernel That Rebuilds Itself](/2026/10/24/embedded-forth-from-forth/), [APL, Lisp and Forth, to Demo an Idea](/2026/10/29/why-i-use-apl-lisp-forth/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A stack

A stack is a pile of values, like a stack of plates. A value goes on at the top, and comes off at the top: the last one on is the first one off. That is all a stack language needs. Its words take their inputs from the top of the stack and put their results back there.

The words of this episode are `+ - * / MOD . .S DUP DROP SWAP OVER`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Infix and postfix

Most languages write `3 + 4`, with the operator between its operands: infix. A stack language writes `3 4 +`, with the operator after them: postfix. Postfix is also called reverse Polish notation. Polish notation, from the Polish logician Jan Łukasiewicz in the 1920s, puts the operator first; reverse Polish puts it last.

Here is `3 4 + .`, one word at a time, with the stack after each (the top on the right):

| Word | What it does | The stack after |
|------|--------------|-----------------|
| `3` | puts 3 on the stack | `3` |
| `4` | puts 4 on top of it | `3 4` |
| `+` | takes the top two, adds them, puts back the sum | `7` |
| `.` | takes the top and prints it | (empty) |

In Forth:

```
3 4 + .          7  ok
```

The result, then `ok`: Forth is ready for the next line.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## No parentheses

In infix, `(2 + 3) * 4` needs its parentheses, and `2 + 3 * 4` needs the rule that `*` goes first. In postfix, neither is needed: `(2 + 3) * 4` is `2 3 + 4 *`, and `2 + 3 * 4` is `2 3 4 * +`.

```
2 3 + 4 * .      20  ok
2 3 4 * + .      14  ok
```

The order of the words is the order of the work. In the second line, 2, 3 and 4 all go on the stack, `*` multiplies the top two, 3 and 4, and `+` adds the 12 to the 2 below it.

Order matters for the operands too. The second operand is the one on top of the stack, so `10 3 -` is 10 minus 3:

```
10 3 - .         7  ok
7 2 / .          3  ok
7 2 MOD .        1  ok
```

`/` divides and keeps the whole number, and `MOD` gives the remainder.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Seeing the stack

`.S` shows the stack without changing it: the depth in angle brackets, then the items, the top on the right.

```
1 2 3 .S         <3 >1 2 3  ok
```

Four words rearrange the stack:

```
5 DUP .S         <2 >5 5  ok
1 2 DROP .S      <1 >1  ok
1 2 SWAP .S      <2 >2 1  ok
1 2 OVER .S      <3 >1 2 1  ok
```

`DUP` copies the top, `DROP` throws it away, `SWAP` trades the top two, and `OVER` copies the second one over the top. With them, a value can be used twice without a name: `5 DUP *` squares 5.

```
5 DUP * .        25  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Words and the stack

Every Forth word takes its inputs from the stack and leaves its outputs there. Its stack effect, written in a comment, says which: what it takes, then `--`, then what it leaves, the top on the right.

```
+     ( a b -- sum )
DUP   ( a -- a a )
SWAP  ( a b -- b a )
```

Values pass from word to word on the stack, with nothing between the words but spaces. There are no variables to name and no arguments to list: one word leaves its result where the next one looks for its input.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Other stack languages

Forth is not the only one. HP's calculators took their input in reverse Polish. PostScript, the page language of printers, is a stack language, and so is dc, the Unix desk calculator. Joy and Factor build programs by putting words one after another, as Forth does. [Uiua](https://www.uiua.org/) is a stack language with arrays, from the APL family. And under Java bytecode and WebAssembly are stack machines: their instructions take their operands from a stack, too.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Forth, from 1968
{: .pos-right}

<figure class="outdent-left">
<img src="{{ '/assets/images/posts/block-1130-green.webp' | relative_url }}" class="no-invert" alt="An IBM 1130: a dark gray desk with a panel of lights above a typewriter and a keyboard of blue and colored keys, beside a cabinet with a blue front and a light gray top" style="width: 280px;">
</figure>

Chuck Moore wrote the first FORTH at Mohasco Industries, on an IBM 1130, in 1968. He meant it as fourth-generation software, but the 1130 kept file names to five letters, so FOURTH became FORTH ([Moore, "Forth - The Early Years"](https://colorforth.github.io/HOPL.html)).

In 1971 Moore moved to the National Radio Astronomy Observatory, where Forth ran the 11-meter radio telescope at Kitt Peak, Arizona, on Honeywell computers and later a PDP-11. FORTH, Inc. followed, founded by Moore, Elizabeth Rather and Edward Conklin, and then the standards: Forth-79, Forth-83, and ANS Forth in 1994 ([Rather, Colburn and Moore, "The Evolution of Forth"](https://www.forth.com/resources/forth-programming-language/)). The current standard is [Forth 2012](https://forth-standard.org/). The [Forth timeline](https://sw-embed.github.io/web-sw-cor24-forth/forth-timeline/) puts these years side by side.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## COR24 Forth, in the browser

<figure class="outdent-right">
<img src="{{ '/assets/images/posts/block-cor24-violet.webp' | relative_url }}" class="no-invert" alt="A green circuit board marked COR24-TB, with a large Lattice FPGA chip, an ISSI memory chip, two red buttons, a USB connector and rows of header pins" style="width: 320px;">
</figure>

COR24 is a 24-bit RISC CPU designed by MakerLisp, a soft CPU for an FPGA, with an emulator written in Rust. [COR24 Forth](https://github.com/sw-embed/sw-cor24-forth) is my Forth for it, and the first of the three Forths in this series: COR24 Forth, [reva-fork](https://github.com/softwarewrighter/reva-fork), and [Forthlet](https://github.com/sw-vibe-coding/forthlet). The examples here ran on its forth-from-forth kernel, the one [that rebuilds itself](/2026/10/24/embedded-forth-from-forth/).

COR24 Forth also runs in the browser, on the COR24 emulator compiled to WebAssembly: [sw-embed.github.io/web-sw-cor24-forth](https://sw-embed.github.io/web-sw-cor24-forth/). Type `3 4 + .`, and it prints 7.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

A stack language keeps its values on a stack, and its words take their inputs from the top and leave their results there. Postfix needs no parentheses: the order of the words is the order of the work. `.S` shows the stack, and `DUP`, `DROP`, `SWAP` and `OVER` rearrange it.

Before the next episode, write `(2 + 3) * (4 - 1)` in postfix and run it in the browser. One answer:

```
2 3 + 4 1 - * .      15  ok
```

The next episode takes up words: listing the words Forth knows, and defining new ones.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- A stack is last on, first off; a stack language's words work on its top.
- Postfix (reverse Polish) puts the operator after its operands, so no parentheses are needed.
- The second operand is the top of the stack: `10 3 -` is 10 minus 3.
- A stack effect, `( before -- after )`, says what a word takes and leaves.
- COR24 Forth runs in the browser; every line here can be typed there.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `+` `-` `*` | `( a b -- n )` | add, subtract, multiply |
| `/` | `( a b -- quotient )` | divide, keeping the whole number |
| `MOD` | `( a b -- remainder )` | the remainder of a divided by b |
| `.` | `( n -- )` | print the top, and take it off |
| `.S` | `( -- )` | show the stack, unchanged |
| `DUP` | `( a -- a a )` | copy the top |
| `DROP` | `( a -- )` | throw the top away |
| `SWAP` | `( a b -- b a )` | trade the top two |
| `OVER` | `( a b -- a b a )` | copy the second over the top |
