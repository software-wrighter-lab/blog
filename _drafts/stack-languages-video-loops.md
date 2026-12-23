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
video_url: "https://www.youtube.com/watch?v=WGztEMcdhZ4"
video_title: "Loops and Recursion: Stack Languages #4"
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
     not yet built at first; updated to the final lesson 5c3bb7b: stack pictures, base case, trampoline, SUM3/BAD3, all rerun) and docs/stack-languages-video-series-plan.md.
     Rerun here: every COR24 Forth line with X_eTaL-video scripts/forth.sh (sw-cor24-forth 0f89bc3, forth-from-forth): all match the
     outline. Reva's leave line with ~/.cargo/bin/reva: 0 1 2 3 4. The exercise answer prints 8 for 6 COLLATZ.
     Beyond the video (Mike: trampolines, mutual recursion without RECURSE, no TCO, deep recursion, per implementation): measured here on
     COR24 Forth 0f89bc3, forthlet b9cb556 (forth/target/release/forthlet) and ~/.cargo/bin/reva; limits found by bisection.
     LEAVE and +LOOP: absent from cor24-forth-WORDS.txt and Forthlet-WORDS.txt; Reva has leave, not +loop.
     Lead image: Mike's block-recursive-stacks.jpg (2026-12-22), a full scene, used as is, 600px.
     Trampoline gutter: Mike's goat-on-trampoline.mp4 (2026-12-22), 12 fps at 320px, played forward then back for a seamless loop, animated WebP.
     Before publishing: recheck against the narrated lesson (scenes, title.txt, description.txt); video_url, video_title and the
     Video row. Date: 12/23, as Mike planned. -->

<img src="{{ '/assets/images/posts/block-recursive-stacks.webp' | relative_url }}" class="post-marker no-invert" alt="A dreamlike scene of stacks within stacks: towers of carved blocks with doorways opening onto more stairs and doorways, stacks of cards and poker chips, and glowing spirals rising from a coiled purple form, with a teacup, an eye, a moth and a crystal caught in the loops" style="width: 205px;">

The fourth episode of the stack languages series is about loops and recursion: words that run their body again and again, and a word that calls itself. Forth has two kinds of loop, one that runs until a flag says stop and one that counts, and both work only inside a definition, as `IF` does. Then a factorial, and the sum of 1 to n three ways: a loop, recursion, and a formula.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Loops and Recursion: Stack Languages #4](https://www.youtube.com/watch?v=WGztEMcdhZ4)<br>[![Video](https://img.youtube.com/vi/WGztEMcdhZ4/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=WGztEMcdhZ4) |
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet), [reva-fork](https://github.com/softwarewrighter/reva-fork), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-04-loops) |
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

Each pass prints the number, takes 1 from it, and asks whether it is zero. The `DROP` at the end throws away the 0 that ended the loop. The stack of `3 COUNTDOWN`, a pass at a time: `3`, then `2` (3 printed), `1`, `0`, where the flag is true, and `DROP` leaves the stack empty.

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

A word can call itself with `RECURSE`. Every recursion needs a base case, where it stops calling itself. The factorial: if n is over 1, multiply it by the factorial of n - 1; a number of 1 or less is left as it is.

```
: FACT ( n -- n! ) DUP 1 > IF DUP 1- RECURSE * THEN ;      ok
5 FACT .      120  ok
```

The stack of `3 FACT`: `3`, `3 2`, `3 2 1` (the last call stops), `3 2` (2 times 1), `6`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Mutual recursion, with a trampoline

<figure class="outdent-left">
<img src="{{ '/assets/images/posts/sl-04-goat-trampoline.webp' | relative_url }}" class="no-invert" alt="A white goat with curved horns bouncing on a small round blue trampoline, landing and springing up again" style="width: 260px;">
<figcaption>Bounce, land, bounce again: nothing waits.</figcaption>
</figure>

A number is even when one less is odd, and odd when one less is even. But a Forth word must be defined before it is used, so `EVEN?` and `ODD?` cannot simply call each other. One way around it is a trampoline: each step does one piece of work and returns a tag naming the next step, and one loop runs the step the tag names, until the tag is 0.

```
: EVEN-STEP ( n -- n' tag ) DUP 0= IF DROP -1 0 ELSE 1- 2 THEN ;      ok
: ODD-STEP ( n -- n' tag ) DUP 0= IF DROP 0 0 ELSE 1- 1 THEN ;      ok
: BOUNCE ( n tag -- f ) BEGIN DUP WHILE 1 = IF EVEN-STEP ELSE ODD-STEP THEN REPEAT DROP ;      ok
: EVEN? ( n -- f ) 1 BOUNCE ;      ok
10 EVEN? .  7 EVEN? .      -1 0  ok
```

Tag 1 means "run `EVEN-STEP`", 2 "run `ODD-STEP`", and 0 "done". The stack of `3 EVEN?`, a bounce at a time: `3 1`, `2 2`, `1 1`, `0 2`, `0 0`, and `DROP` leaves 0, false. With `RECURSE`, each call waits on the return stack for the one it made; here no call waits, so the depth does not grow.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The sum of 1 to n, three ways

A loop, recursion, and Gauss's formula, n(n + 1)/2:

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

Each pass must leave the stack as the next pass expects: `GCD` keeps two items, `SUMN` one running sum. Forth does not check it, as it does not check the two ways of `IF`. `BAD3` has one `DUP` too many, and each pass leaves an extra item:

```
: SUM3 ( -- n ) 0 3 0 DO I + LOOP ;      ok
SUM3 .S      <1 >3  ok
: BAD3 ( -- n ) 0 3 0 DO DUP I + LOOP ;      ok
BAD3 .S      <4 >0 0 1 3  ok
```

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

## Beyond the video: forward calls, tail calls, and depth

The video stops at the trampoline with tags. Here is what lies around it, tried on all three Forths.

**Calling a word not yet defined.** A trampoline is one way around the rule that a word must be defined before it is used. Two others call a word indirectly, which later episodes take up. On COR24 Forth, a variable can hold a word's execution token, put on the stack by `'` (tick), and `EXECUTE` runs it:

```
VARIABLE 'ODD      ok
: EVENR? ( n -- f ) DUP 0= IF DROP -1 ELSE 1- 'ODD @ EXECUTE THEN ;      ok
: ODDR? ( n -- f ) DUP 0= IF DROP 0 ELSE 1- EVENR? THEN ;      ok
' ODDR? 'ODD !      ok
10 EVENR? .  7 EVENR? .      -1 0  ok
```

`EVENR?` calls whatever word `'ODD` holds, and `' ODDR? 'ODD !` fills it in once `ODDR?` exists. Forthlet and Reva have `DEFER` and `IS`, which do the same with a name of its own: `DEFER ODD?` makes a word to be filled in later. Both are true mutual recursion: every call waits on the return stack, as with `RECURSE`.

**A full trampoline.** `BOUNCE` uses tags that stand for its steps. A full trampoline returns the next word itself, its execution token, and the loop `EXECUTE`s it until it gets 0:

```
VARIABLE 'T-ODD      ok
: T-EVEN ( n -- f 0 | n' xt ) DUP 0= IF DROP -1 0 ELSE 1- 'T-ODD @ THEN ;      ok
: T-ODD ( n -- f 0 | n' xt ) DUP 0= IF DROP 0 0 ELSE 1- ['] T-EVEN THEN ;      ok
' T-ODD 'T-ODD !      ok
: TRAMPOLINE ( x xt -- result ) BEGIN ?DUP WHILE EXECUTE REPEAT ;      ok
10 ' T-EVEN TRAMPOLINE .  7 ' T-EVEN TRAMPOLINE .      -1 0  ok
100000 ' T-EVEN TRAMPOLINE .      -1  ok
```

`['] T-EVEN` compiles `T-EVEN`'s token into `T-ODD`; the variable is needed once more because `T-EVEN` names `T-ODD` before it exists. However many bounces it takes, the return stack never holds more than one step. On Forthlet the `DEFER` version of `EVEN?` overflows its return stack at 4,000, and this trampoline runs 1,000,000 bounces.

**Tail calls.** A call that is the last thing a word does could be a jump instead, and then it would not wait on the return stack at all: tail-call optimization, which Scheme requires of every implementation. COR24 Forth and Forthlet do not do it. `SEE` shows a recursive call followed by the return:

```
: CNT ( n -- 0 ) DUP IF 1- RECURSE THEN ;      ok
SEE CNT      DUP 0BRANCH 9 1- CNT ;
```

Reva does it, for a call just before `;`, or before its `;then`. `: cnt ( n -- ) 0; 1- cnt ;` (`0;` leaves the word when the top is 0) compiles its last call as an x86 jump, and runs 100,000,000 deep. But in `: deep dup if 1- deep then ;` the `then` comes between, the call stays a call, and it overflows. Reva's `notail` turns the optimizer off for a word that needs a real return.

**How deep.** Each call that waits takes a cell on the return stack, and what a recursion leaves on the data stack, as `SUMR` leaves every n, takes cells there. How many fit is up to each implementation, not the language. Measured on these three:

| | COR24 Forth | Forthlet | Reva |
|---|---|---|---|
| Data stack | about 1,000 items (1,000 fit, 1,020 do not) | about 4,090 | about 35,580 |
| Return stack | over 300,000 calls (1,000,000 do not fit) | about 4,095 | about 16,378 |
| Past the limit | stops answering, with no message | "stack overflow" or "return stack overflow", and carries on | "return stack overflow", naming the calls that led there; a data stack overflow is a bad memory access, which it catches |
| Tail calls | no | no | yes, before `;` or `;then` |

So `1000 SUMR .` works on all three, and `10000 SUMR .` only on Reva. A loop, a trampoline, or a tail call that Reva turns into a jump runs at any depth.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

`BEGIN UNTIL` tests at the end, `BEGIN WHILE REPEAT` in the middle, and `BEGIN AGAIN` never stops. `DO LOOP` counts, with `I` its index and `J` the outer one, and `?DO` may not run at all. `LEAVE` and `UNLOOP EXIT` get out early. `RECURSE` lets a word call itself. Each pass of a loop must leave the stack balanced. A trampoline turns mutual recursion into a loop, and so never runs out of return stack.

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
- A trampoline runs mutual recursion as a loop; how deep plain recursion can go depends on each Forth's stacks, and only Reva turns tail calls into jumps.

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
