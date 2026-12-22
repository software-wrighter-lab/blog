---
layout: post
title: "Stack Languages #4: Loops and Recursion"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, loops, recursion, begin-until, do-loop, video, teaching]
keywords: "Forth loops, BEGIN UNTIL, BEGIN WHILE REPEAT, AGAIN, DO LOOP, +LOOP, ?DO, I J, LEAVE, UNLOOP, RECURSE, Forth recursion, COR24 Forth, Forthlet, stack languages video series"
abstract: "Fourth in the Stack Languages series: loops and recursion. BEGIN UNTIL tests at the end, BEGIN WHILE REPEAT in the middle, and BEGIN AGAIN never stops; DO LOOP counts, with I its index, J the outer index in a nested loop, and ?DO for a loop that may not run at all; LEAVE and UNLOOP get out early; and RECURSE lets a word call itself. A countdown, Euclid's GCD, squares, a multiplication table, the factorial, and the sum of 1 to n three ways. Every line is run on COR24 Forth, or on Reva where noted, with what it printed."
series: "Stack Languages"
series_part: 4
date: 2026-12-23 00:15:00 -0800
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

<!-- DRAFT (2026-12-22), Mike: "for next sl video 1st para: .../block-recursive-stacks.jpg (for tomorrow's planned post)", then
     "check video repo outline". From X_eTaL-video lessons/sl-04-loops/outline.md at 9ab579c (saga step sl-04-loops; the lesson itself
     not yet built) and docs/stack-languages-video-series-plan.md.
     Rerun here: every COR24 Forth line with X_eTaL-video scripts/forth.sh (sw-cor24-forth 0f89bc3, forth-from-forth): all match the
     outline. Reva's leave line with ~/.cargo/bin/reva: 0 1 2 3 4. The exercise answer prints 8 for 6 COLLATZ.
     LEAVE and +LOOP: absent from cor24-forth-WORDS.txt and Forthlet-WORDS.txt; Reva has leave, not +loop.
     Lead image: Mike's block-recursive-stacks.jpg (2026-12-22), a full scene, used as is, 600px.
     Before publishing: recheck against the narrated lesson (scenes, title.txt, description.txt); video_url, video_title and the
     Video row. Date: 12/23, as Mike planned. -->

<img src="{{ '/assets/images/posts/block-recursive-stacks.webp' | relative_url }}" class="post-marker no-invert" alt="A dreamlike scene of stacks within stacks: towers of carved blocks with doorways opening onto more stairs and doorways, stacks of cards and poker chips, and glowing spirals rising from a coiled purple form, with a teacup, an eye, a moth and a crystal caught in the loops" style="width: 205px;">

The fourth episode of the stack languages series is about loops and recursion: words that run their body again and again, and a word that calls itself. Forth has two kinds of loop, one that runs until a flag says stop and one that counts, and both work only inside a definition, as `IF` does. Then a factorial, and the sum of 1 to n three ways: a loop, recursion, and a formula.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [reva-fork](https://github.com/softwarewrighter/reva-fork), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-04-loops) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [Words](/2026/12/21/stack-languages-video-words/), [Flags and Decisions](/2026/12/22/stack-languages-video-flags/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The last episode](/2026/12/22/stack-languages-video-flags/) was about flags and decisions: comparisons, true and false, and `IF ELSE THEN`. This one is about repeating.

The words of this episode are `BEGIN UNTIL WHILE REPEAT AGAIN DO LOOP +LOOP ?DO I J LEAVE UNLOOP RECURSE`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed. One ran on Reva instead, where COR24 Forth lacks a word, and is marked.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## BEGIN UNTIL

`BEGIN` marks the top of a loop. The loop runs its body, then `UNTIL` takes a flag: false goes around again, and true ends the loop. A countdown:

```
: COUNTDOWN ( n -- ) BEGIN DUP . 1- DUP 0= UNTIL DROP ;      ok
5 COUNTDOWN      5 4 3 2 1  ok
```

Each pass prints the number, takes 1 from it, and asks whether it is zero. The `DROP` at the end throws away the 0 that ended the loop.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## BEGIN WHILE REPEAT

Here the test is in the middle. `WHILE` takes a flag: true runs the rest of the body, and `REPEAT` goes back to `BEGIN`; false leaves the loop. The greatest common divisor, by Euclid:

```
: GCD ( a b -- gcd ) BEGIN DUP WHILE TUCK MOD REPEAT DROP ;      ok
48 18 GCD .      6  ok
```

`DUP WHILE` goes on while b is not zero, and `TUCK MOD` turns `a b` into `b a mod b`. Its stack, a pass at a time:

| Pass | The stack |
|------|-----------|
| start | `48 18` |
| 1 | `18 12` |
| 2 | `12 6` |
| 3 | `6 0` |

The 0 ends the loop, and `DROP` leaves 6.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## DO LOOP

`DO` takes a limit and a start from the stack, and `LOOP` adds 1 to the index and goes back, until the index reaches the limit. `I` puts the index on the stack. The loop stops before the limit, so `SQUARES` adds 1 to n first:

```
: SQUARES ( n -- ) 1+ 1 DO I DUP * . LOOP ;      ok
5 SQUARES      1 4 9 16 25  ok
```

Standard Forth also has `+LOOP`, which adds a step of its own to the index. None of the three Forths of this series has it, but `BEGIN WHILE REPEAT` does the same:

```
: EVENS ( -- ) 0 BEGIN DUP 10 < WHILE DUP . 2 + REPEAT DROP ;      ok
EVENS      0 2 4 6 8  ok
```

`DO` always runs its body at least once. `?DO` skips the loop when the limit and the start are equal:

```
: NONE ( -- ) 0 0 ?DO I . LOOP ;      ok
NONE       ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Nested loops and J

In an inner loop, `I` is the inner index and `J` the index of the loop around it. A multiplication table:

```
: TABLE ( -- ) 4 1 DO 4 1 DO I J * . LOOP CR LOOP ;      ok
TABLE
1 2 3
2 4 6
3 6 9
 ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Leaving early

`LEAVE` ends a loop at once. COR24 Forth and Forthlet do not have it, so it ran on Reva, which spells it `leave`:

```
\ on Reva
: l 10 0 do i dup . 4 = if leave then loop ;  l      0 1 2 3 4
```

To leave the whole word from inside a loop, `UNLOOP` drops the loop's index and limit, then `EXIT` returns:

```
: FIND5 ( -- ) 10 0 DO I 5 = IF I . UNLOOP EXIT THEN LOOP ;      ok
FIND5      5  ok
```

The index and the limit are not on the data stack. They live on a second stack, the return stack, which a later episode takes up.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## RECURSE

A word can call itself with `RECURSE`. The factorial: if n is over 1, multiply it by the factorial of n - 1.

```
: FACT ( n -- n! ) DUP 1 > IF DUP 1- RECURSE * THEN ;      ok
5 FACT .      120  ok
```

The sum of 1 to n, three ways: a loop, recursion, and Gauss's formula, n(n + 1)/2.

```
: SUMN ( n -- sum ) 0 SWAP 1+ 1 DO I + LOOP ;      ok
: SUMR ( n -- sum ) DUP IF DUP 1- RECURSE + THEN ;      ok
: SUMF ( n -- sum ) DUP 1+ * 2 / ;      ok
100 SUMN .  100 SUMR .  100 SUMF .      5050 5050 5050  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A loop must balance

Each pass must leave the stack as the loop expects: `GCD` keeps two items, `SUMN` one running sum. Forth does not check it, as it does not check the two ways of `IF`. A pass that leaves one item too many grows the stack on every turn.

`BEGIN AGAIN` is a loop that never ends. `SEE` shows it is a branch back:

```
: FOREVER BEGIN AGAIN ;      ok
SEE FOREVER      BRANCH -3 ;
```

The interpreter that reads each line you type is such a loop.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

`BEGIN UNTIL` tests at the end, `BEGIN WHILE REPEAT` in the middle, and `BEGIN AGAIN` never stops. `DO LOOP` counts, with `I` its index and `J` the outer one, and `?DO` may not run at all. `LEAVE` and `UNLOOP EXIT` get out early. `RECURSE` lets a word call itself. Each pass of a loop must leave the stack balanced.

Before the next episode, define `COLLATZ ( n -- steps )`: while n is over 1, halve it when it is even, or make it 3n + 1 when it is odd, counting the steps. `6 COLLATZ .` should print 8. One answer:

```
: COLLATZ ( n -- steps ) 0 SWAP BEGIN DUP 1 > WHILE DUP 2 MOD IF 3 * 1+ ELSE 2 / THEN SWAP 1+ SWAP REPEAT DROP ;      ok
6 COLLATZ .      8  ok
```

The count sits under n, and `SWAP 1+ SWAP` adds 1 to it on each pass.

The next episode takes up memory and data: `VARIABLE CONSTANT ! @ +! HERE , ALLOT CREATE`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- `BEGIN ... UNTIL` runs until a flag is true; `BEGIN ... WHILE ... REPEAT` tests in the middle.
- `DO ... LOOP` counts from a start up to, not including, a limit; `I` and `J` are the indexes.
- `?DO` skips a loop with nothing to do; `LEAVE` and `UNLOOP EXIT` end one early.
- `RECURSE` calls the word being defined.
- Forth does not check that a loop keeps the stack balanced; each pass must.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `BEGIN` | `( -- )` | the top of a loop |
| `UNTIL` | `( flag -- )` | back to `BEGIN` if false |
| `WHILE` | `( flag -- )` | go on if true, else leave the loop |
| `REPEAT` | `( -- )` | back to `BEGIN` |
| `AGAIN` | `( -- )` | back to `BEGIN`, always |
| `DO` | `( limit start -- )` | start a counted loop |
| `?DO` | `( limit start -- )` | the same, skipped when they are equal |
| `LOOP` | `( -- )` | add 1 to the index, back to `DO` unless it reached the limit |
| `+LOOP` | `( n -- )` | add n to the index (standard; not in these three Forths) |
| `I` `J` | `( -- n )` | the index, the outer index |
| `LEAVE` | `( -- )` | end the loop now |
| `UNLOOP` | `( -- )` | drop the loop's index and limit, before `EXIT` |
| `RECURSE` | `( -- )` | call the word being defined |
