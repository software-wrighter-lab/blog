---
layout: post
title: "Stack Languages #3: Flags and Decisions"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, reva, flags, comparisons, if-else-then, boolean, bitwise, video, teaching]
keywords: "Forth flags, Forth true -1, Forth comparisons, = <> < > 0= 0<, U< unsigned compare, TRUE FALSE, AND OR XOR INVERT, IF ELSE THEN, Forth conditionals, ABS with IF, MAX with IF, SIGNUM, flags as numbers, COR24 Forth, Forthlet, Reva, stack languages video series"
abstract: "Third in the Stack Languages series: flags and decisions. A comparison leaves a flag on the stack: true is -1, every bit set, and false is 0. The comparisons = <> < > 0= 0< and the unsigned U<; TRUE and FALSE; AND, OR, XOR and INVERT, which work on bits and so on flags; IF THEN and IF ELSE THEN, with ABS, MAX and a sign word written with them; flags used as numbers; and what IF, ELSE and THEN are themselves. Every line is run on COR24 Forth, or on Forthlet or Reva where noted, with what it printed."
series: "Stack Languages"
series_part: 3
date: 2026-12-22 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=OLVGui9NxAs"
video_title: "Flags and Decisions: Stack Languages #3"
repo_urls:
  - url: "https://github.com/sw-embed/sw-cor24-forth"
    title: "sw-cor24-forth"
  - url: "https://github.com/sw-embed/web-sw-cor24-forth"
    title: "web-sw-cor24-forth"
  - url: "https://github.com/sw-vibe-coding/forthlet"
    title: "forthlet"
  - url: "https://github.com/softwarewrighter/reva-fork"
    title: "reva-fork"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-22), Mike: "use it for the SL#3 draft". From X_eTaL-video lessons/sl-03-flags/outline.md at 9a9f7b7 (saga step
     034-sl-03-flags), updated to d30272c plus its uncommitted narration edits at 11:48: ANS Forth named TRUE and FALSE; BIG? leaves nothing; then 5cb6fb4 (12:19): both ways should leave the same number of items, unchecked. Video title (title.txt): "Flags and Decisions: Stack Languages #3"; scene 20 final at c5a7be5; video OLVGui9NxAs (oembed title matches) and docs/stack-languages-video-series-plan.md.
     Rerun here: every COR24 Forth line with X_eTaL-video scripts/forth.sh (sw-cor24-forth 0f89bc3, forth-from-forth): all match the
     outline; ." and U< are unknown to it (?). Forthlet lines with forthlet/forth/target/release/forthlet (forthlet b9cb556): ?NEG
     prints "negative" for -5 and nothing for 5; TRUE and U< unknown. Reva lines with ~/.cargo/bin/reva: -1 1 u< . 1 -1 u< .
     true . false . print 0 -1 -1 0. The exercise answer (ROT MIN MAX) prints 10 0 7 for 15, -5 and 7.
     Lead image: Mike's block-a-forth-blocks.jpg (2026-12-22), green background keyed out, 600px.
     Before publishing: the date is a guess (12/22); add video_url, video_title and the Video row once the video is public; recheck
     against the lesson once narrated (title.txt, description.txt). -->

<img src="{{ '/assets/images/posts/block-a-forth-blocks.webp' | relative_url }}" class="post-marker no-invert" alt="Wooden toy blocks spelling FORTH, with an A block on top, among wooden toys: a boy in a cap, a girl in a polka-dot dress, a bird, a dog, a tulip and a train" style="width: 205px;">

The third episode of the stack languages series is about flags and decisions. A comparison in Forth leaves a flag on the stack, a number that means true or false, and `IF` takes that flag to choose what runs. On the way: why true is -1, comparing numbers as unsigned, the words that work on bits, and a few familiar words written again with `IF`.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Flags and Decisions: Stack Languages #3](https://www.youtube.com/watch?v=OLVGui9NxAs)<br>[![Video](https://img.youtube.com/vi/OLVGui9NxAs/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=OLVGui9NxAs) |
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet), [reva-fork](https://github.com/softwarewrighter/reva-fork), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-03-flags) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [Words](/2026/12/21/stack-languages-video-words/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The last episode](/2026/12/21/stack-languages-video-words/) was about words: the dictionary, defining words with `:` and `;`, stack effects, and more words for the stack. This one is about choosing: comparing numbers, and running one set of words or another.

The words of this episode are `= <> < > 0= 0< U< TRUE FALSE AND OR XOR INVERT IF ELSE THEN`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed. A few ran on Forthlet or on Reva instead, where COR24 Forth lacks a word, and are marked.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A flag

`3 4 <` asks: is 3 less than 4? 3 goes on the stack, then 4, and `<` takes both and leaves a flag. Here it is true, which Forth writes as -1. `4 3 <` is false, 0.

Why -1? It is the number with every bit set, and false, 0, has every bit clear. Forth-79 used 1 for true; Forth-83 changed it to -1. ANS Forth kept it, and named the two values `TRUE` and `FALSE`. The reason shows up below, when flags meet `AND` and `OR`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Comparisons

Each comparison takes two numbers and leaves a flag: `=` equal, `<>` not equal, `<` less than, `>` greater than. Two more test a single number: `0=` asks whether it is zero, and `0<` whether it is negative.

```
3 4 < .      -1  ok
4 3 < .      0  ok
3 3 = .      -1  ok
3 4 <> .      -1  ok
3 4 > .      0  ok
0 0= .  5 0= .      -1 0  ok
-5 0< .  5 0< .      -1 0  ok
```

-1 is less than 1. But read as an unsigned number, -1 is the largest there is, every bit set. `U<` compares that way. COR24 Forth and Forthlet do not have it, so it ran on Reva, which spells its words in lower case:

```
-1 1 < .      -1  ok
\ on Reva
-1 1 u< .      0
1 -1 u< .      -1
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## TRUE and FALSE

COR24 Forth does not have them, but two short definitions make them. Reva has them, in lower case:

```
: TRUE -1 ;      ok
: FALSE 0 ;      ok
TRUE . FALSE .      -1 0  ok
\ on Reva
true . false .      -1 0
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## AND, OR, XOR and INVERT

These four work on bits. 12 is 1100 in binary, and 10 is 1010. `AND` keeps the bits set in both, 1000, which is 8. `OR` keeps the bits set in either, 1110, 14. `XOR` keeps the bits that differ, 0110, 6.

```
\ 12 is 1100, 10 is 1010
12 10 AND .      8  ok
12 10 OR .      14  ok
12 10 XOR .      6  ok
```

Since true is all ones and false all zeros, the same words combine flags. 3 is less than 4, and 5 is less than 6, so the `AND` of the two is true. `INVERT` flips every bit, so it turns true into false and false into true:

```
3 4 < 5 6 < AND .      -1  ok
-1 0 AND .      0  ok
0 -1 OR .      -1  ok
TRUE INVERT .      0  ok
0 INVERT .      -1  ok
```

That is why true is -1. With true as 1, `INVERT` would turn it into -2, which is not false.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## IF THEN

`IF` takes a flag. When it is true, the words up to `THEN` run; when it is false, they are skipped. `IF` works only inside a definition. `?NEG` prints "negative" for a negative number. It ran on Forthlet, which has `."` to print text:

```
\ on Forthlet
: ?NEG ( n -- ) 0< IF ." negative" THEN ;
-5 ?NEG      negative
5 ?NEG
```

COR24 Forth already has `ABS`, but here it is again, written with `IF`: copy the number, test the copy with `0<`, and if it is negative, negate it.

```
: ABS ( n -- u ) DUP 0< IF NEGATE THEN ;      ok
-7 ABS .      7  ok
7 ABS .      7  ok
```

Its stack, a word at a time, for -7:

| Word | The stack after |
|------|-----------------|
| `-7` | `-7` |
| `DUP` | `-7 -7` |
| `0<` | `-7 -1` |
| `IF` | `-7` (true: go on) |
| `NEGATE` | `7` |
| `THEN` | `7` |

For 7, `0<` leaves false, 0, and `IF` skips to `THEN`, leaving 7 as it was.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## IF ELSE THEN

With `ELSE`, one of two ways runs. `BIG?` prints Y for a number over 100, and N otherwise. `EMIT` prints a character by its code: 89 is Y and 78 is N. Each way leaves one code on the stack, and `EMIT` takes it, so `BIG?` as a whole leaves nothing, as its stack effect says. Both ways of an `IF` should leave the same number of items on the stack; Forth does not check it, and a word whose two ways differ leaves the stack different depending on its input.

```
: BIG? ( n -- ) 100 > IF 89 ELSE 78 THEN EMIT ;      ok
500 BIG?      Y ok
5 BIG?      N ok
```

`MAX`, written with `IF`: copy the pair and compare them; if the first is less, swap them; then drop the top, and the larger one is left.

```
: MAX ( a b -- max ) 2DUP < IF SWAP THEN DROP ;      ok
3 8 MAX .      8  ok
8 3 MAX .      8  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Flags as numbers

A flag is a number, so it works in arithmetic. `AND` with a flag keeps a value or makes it zero, and `NEGATE` turns true into 1, for counting:

```
5 3 > 10 AND .      10  ok
5 7 > 10 AND .      0  ok
3 4 < NEGATE .      1  ok
```

One `IF` can sit inside another, each with its own `THEN`. `SIGNUM` leaves -1, 0 or 1 for the sign of a number:

```
: SIGNUM ( n -- -1|0|1 ) DUP 0< IF DROP -1 ELSE 0= IF 0 ELSE 1 THEN THEN ;      ok
-9 SIGNUM .  0 SIGNUM .  9 SIGNUM .      -1 0 1  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What IF, ELSE and THEN are

`IF`, `ELSE` and `THEN` are Forth words too. They run while a definition is being compiled, and build a branch, a jump, into it. `SEE` shows their Forth:

```
SEE THEN      HERE @ OVER - SWAP ! ;   ok
SEE ELSE      LIT BRANCH , HERE @ LIT 0 , SWAP HERE @ OVER - SWAP ! ;   ok
```

How they work comes in a later episode. The episode ends on the [live page](https://sw-embed.github.io/web-sw-cor24-forth/), defining `ABS` and trying it: `-7 ABS .` prints 7.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

A comparison leaves a flag: true is -1, every bit set, and false is 0. `AND`, `OR`, `XOR` and `INVERT` work on bits, and so on flags. `IF` takes a flag and runs the words up to `THEN`, or up to `ELSE`, when it is true. A flag is a number, and can be used as one.

Before the next episode, define `CLAMP ( n lo hi -- n' )`, which keeps n between lo and hi, and try `15 0 10 CLAMP .`; it should print 10. One answer, with no `IF` at all:

```
: CLAMP ( n lo hi -- n' ) ROT MIN MAX ;      ok
15 0 10 CLAMP .  -5 0 10 CLAMP .  7 0 10 CLAMP .      10 0 7  ok
```

The next episode takes up loops and recursion: `BEGIN UNTIL WHILE REPEAT DO LOOP RECURSE`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- A comparison leaves a flag: true is -1 (every bit set), false is 0.
- `U<` compares as unsigned: -1 is then the largest number.
- `AND`, `OR`, `XOR` and `INVERT` work on bits, so they also combine and flip flags.
- `IF ... THEN` and `IF ... ELSE ... THEN` choose what runs; they work only inside a definition.
- A flag is a number: `AND` with it keeps or clears a value, `NEGATE` turns true into 1.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `=` `<>` | `( a b -- flag )` | equal, not equal |
| `<` `>` | `( a b -- flag )` | less than, greater than |
| `U<` | `( u1 u2 -- flag )` | less than, unsigned |
| `0=` | `( n -- flag )` | is it zero |
| `0<` | `( n -- flag )` | is it negative |
| `TRUE` `FALSE` | `( -- flag )` | -1, 0 |
| `AND` `OR` `XOR` | `( a b -- n )` | bitwise and, or, exclusive or |
| `INVERT` | `( n -- n' )` | flip every bit |
| `IF` | `( flag -- )` | run on to `ELSE` or `THEN` if true |
| `ELSE` | `( -- )` | the other way, when the flag was false |
| `THEN` | `( -- )` | end the choice |
