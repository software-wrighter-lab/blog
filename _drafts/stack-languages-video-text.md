---
layout: post
title: "Stack Languages #6: Text and Numbers"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, reva, text, strings, number-bases, pictured-numbers, formatting, video, teaching]
keywords: "Forth text output, EMIT CR SPACE SPACES, BL, TYPE, Forth strings, .\" S\", CHAR [CHAR] COUNT, counted string, BASE HEX DECIMAL, Forth number base, pictured numeric output, <# # #S HOLD SIGN #>, .R right aligned, U., COR24 Forth, Forthlet, Reva, stack languages video series"
abstract: "Sixth in the Stack Languages series: text and numbers. EMIT, CR and SPACE print characters; a string is two items on the stack, an address and a length, printed by TYPE; CHAR and COUNT turn letters and counted strings into numbers; BASE sets the number base, with HEX and DECIMAL; and pictured numbers build a number's text a digit at a time, for a time like 12:05, leading zeros, and right-aligned columns. COR24 Forth has only the smallest of these, so the rest are defined from them in a few lines. Every line is run on COR24 Forth, or on Forthlet or Reva where noted, with what it printed."
series: "Stack Languages"
series_part: 6
date: 2026-12-26 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=XYX9f8wLiaM"
video_title: "Text and Numbers: Stack Languages #6"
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

<!-- DRAFT (2026-12-24, for Saturday 12/26). Mike: "sl6 is in two days ... I want a corresponding sl6 draft post to also be
     published in 2 days"; lead image (and abstract): an animated image from sl-text-numbers-yawn-dragon.mp4, looped forward
     then back (block-text-numbers-yawn-dragon.webp, 300px, 10 fps, 1.06 MB). From X_eTaL-video lessons/sl-06-text/outline.md
     at 62d4eeb. Every COR24 line rerun with scripts/forth.sh (sw-cor24-forth 0f89bc3): all output matched; BUF . gives 7231
     with BL, SPACES and TYPE defined first, as in the outline's session. Forthlet (50073ab) strings, CHAR, [CHAR], COUNT
     rerun: matched. U. is missing on all three (COR24 ?, Forthlet U. ?, Reva unknown word); Reva has spaces and .r
     (42 5 .r right aligned). The BIN answer is ours, run on COR24: 10 BIN gives 1010, BASE stays 10; 5 BIN 101, 255 BIN 11111111.
     Still needed: video_url, video_title and the Video row (title "Text and Numbers: Stack Languages #6"). Rechecked 2026-12-26 against title.txt and description.txt (X_eTaL-video b459746): sections, code and results match; that commit only reworded narration. -->

<img src="{{ '/assets/images/posts/block-text-numbers-yawn-dragon.webp' | relative_url }}" class="post-marker no-invert" alt="A small green dragon on an old wooden table under a starry sky yawns beside an open illuminated book, a table of numbers on its page, and a closed leather book with jeweled gold corners, as the view moves in close and back out; glowing runes circle the tabletop" style="width: 300px;">

The sixth episode of the stack languages series is about text and numbers: printing characters and strings, and printing numbers the way you want them, in any base, with leading zeros, signs and aligned columns. A string turns out to be two numbers on the stack, an address and a length, and a number's text is built a digit at a time from the right.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Text and Numbers: Stack Languages #6](https://www.youtube.com/watch?v=XYX9f8wLiaM)<br>[![Video](https://img.youtube.com/vi/XYX9f8wLiaM/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=XYX9f8wLiaM) |
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet), [reva-fork](https://github.com/softwarewrighter/reva-fork), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-06-text) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [Words](/2026/12/21/stack-languages-video-words/), [Flags and Decisions](/2026/12/22/stack-languages-video-flags/), [Loops and Recursion](/2026/12/23/stack-languages-video-loops/), [Memory and Data](/2026/12/24/stack-languages-video-memory/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The last episode](/2026/12/24/stack-languages-video-memory/) was about memory and data: variables, constants, the dictionary, and arrays. This one is about output: characters, strings, and numbers.

The words of this episode are `EMIT CR SPACE SPACES BL TYPE ." S" CHAR [CHAR] COUNT BASE HEX DECIMAL <# # #S HOLD SIGN #> .R`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed. COR24 Forth is small: it has `EMIT CR SPACE BASE HEX DECIMAL`, but no strings, no `SPACES` or `BL`, and no pictured numbers or `.R`. So most of the rest are defined here from those few, in a line or two each, and the string words run on Forthlet, which has them. Those lines are marked.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## EMIT, CR and SPACE

`EMIT` takes a number and prints it as a character, `CR` starts a new line, and `SPACE` prints one space:

```
65 EMIT CR 66 EMIT
A
B ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## SPACES and BL, defined

COR24 Forth has neither. `BL` is the number of a space, 32, and `SPACES` prints that many spaces, with the `?DO` loop from [the loops episode](/2026/12/23/stack-languages-video-loops/), which does nothing for zero:

```
: BL 32 ;      ok
BL .      32  ok
: SPACES ( n -- ) 0 ?DO SPACE LOOP ;      ok
65 EMIT 3 SPACES 66 EMIT      A   B ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Strings: ." S" and TYPE

On Forthlet. `."` prints the text up to the next quote. `S"` leaves the string on the stack as two items, its address and its length, and `TYPE` prints them:

```
: GREET ( -- ) ." Hello, Forth" CR ; GREET      Hello, Forth
S" stack" . .      5 6950
S" stack" TYPE      stack
```

`. .` prints the length first, 5, because it is on top, then the address. A string is an address and a length: two numbers, like everything else on the stack.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## TYPE, defined

For COR24 Forth, `TYPE` is a loop over the bytes, with `C@` from [the memory episode](/2026/12/24/stack-languages-video-memory/) and `EMIT`:

```
: TYPE ( a n -- ) 0 ?DO DUP C@ EMIT 1+ LOOP DROP ;      ok
```

The address stays on the stack: each pass prints the byte there and steps it on by one, and `DROP` removes it at the end.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## CHAR, [CHAR] and COUNT

On Forthlet. `CHAR A` leaves the number of the letter A; inside a definition, the word is `[CHAR]`. `COUNT` turns a counted string, one that keeps its length in its first byte, into an address and a length:

```
CHAR A .      65
: A? ( c -- f ) [CHAR] A = ; 65 A? .      -1
CREATE HI 2 C, 104 C, 105 C,  HI COUNT TYPE      hi
```

`HI` is the length, 2, then the codes for h and i.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## BASE, HEX and DECIMAL

`BASE` is a variable: the number base Forth uses to read and print numbers. `HEX` sets it to sixteen and `DECIMAL` to ten, and any base can be stored in it:

```
BASE @ .      10  ok
DECIMAL 255 HEX . DECIMAL      FF  ok
2 BASE ! 5 . DECIMAL      101  ok
```

A number is the same number in any base; only how it is read and printed changes. End with `DECIMAL`, or every number after it is read in the base you left.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Pictured numbers, defined

Standard Forth builds a number's text from the right, a digit at a time, into a buffer. `<#` starts, `#` adds one digit, `#S` adds the rest, `HOLD` adds any character, `SIGN` adds a minus sign for a negative number, and `#>` leaves the text as an address and a length, for `TYPE`. Standard Forth does this with double numbers (two cells); these take a single cell. For COR24 Forth:

```
VARIABLE BUF  30 ALLOT  VARIABLE HLD  BUF .      7231  ok
: <# ( n -- n ) BUF 30 + HLD ! ;      ok
: HOLD ( c -- ) HLD @ 1- DUP HLD ! C! ;      ok
: # ( n -- n/base ) BASE @ /MOD SWAP DUP 9 > IF 7 + THEN 48 + HOLD ;      ok
: #S ( n -- 0 ) BEGIN # DUP 0= UNTIL ;      ok
: #> ( n -- a len ) DROP HLD @ BUF 30 + OVER - ;      ok
: SIGN ( n -- ) 0< IF 45 HOLD THEN ;      ok
```

`HLD` holds the address of the last character held, and it starts at the buffer's end; `HOLD` steps it back one and stores a character there. `#` divides by the base: the remainder becomes a digit (48 is the character 0, and `7 +` skips ahead to A for a digit over nine), and the quotient stays on the stack for the next digit. `#S` keeps going until the quotient is zero, so it always adds at least one digit.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Pictured numbers, used

A time, a sign, leading zeros, and hex:

```
1205 <# # # 58 HOLD #S #> TYPE      12:05 ok
-42 DUP ABS <# #S SWAP SIGN #> TYPE      -42 ok
7 <# # # #> TYPE      07 ok
255 HEX <# #S #> TYPE DECIMAL      FF ok
```

58 is the colon. The stack, for the time: `1205`, then `120` with `5` held, `12` with `05` held, the colon held, then `0` with `12:05` held; `#>` drops the 0 and leaves the address and length. For -42, the digits come from its absolute value, and the original number, kept underneath, tells `SIGN` whether to add the minus.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## .R, defined

`.R` prints a number right aligned in a field of a given width. It builds the text with the pictured number words, then prints as many spaces as the field has left over:

```
: .R ( n w -- ) SWAP <# #S #> ROT OVER - SPACES TYPE ;      ok
42 5 .R         42 ok
```

The field is 5 wide and 42 takes 2, so three spaces come first. (This one is for numbers that are not negative; it has no `SIGN`.)

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A number table, aligned

Squares and cubes in columns:

```
: ROW ( n -- ) DUP 4 .R DUP DUP * 6 .R DUP DUP * * 8 .R CR ;      ok
: TABLE ( n -- ) 1+ 1 DO I ROW LOOP ;      ok
5 TABLE
   1     1       1
   2     4       8
   3     9      27
   4    16      64
   5    25     125
 ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Which Forth

COR24 Forth has `EMIT`, `CR`, `SPACE` and `BASE`, and everything else here was built from them in a few lines. Forthlet has the string words. Reva has `spaces`, `.r` and the string words, in lower case. Standard Forth also has `U.`, which prints a number as unsigned; none of the three has it, so it is named here but not run.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

`EMIT` prints a character, a string is an address and a length that `TYPE` prints, `BASE` decides how numbers are read and printed, and pictured numbers build a number's text from the right, a digit at a time.

Before the next episode, define `BIN ( n -- )`, which prints a number in binary and leaves `BASE` as it was: `10 BIN` should print 1010. One answer:

```
: BIN ( n -- ) BASE @ SWAP 2 BASE ! . BASE ! ;      ok
10 BIN      1010  ok
BASE @ .      10  ok
```

`BASE @ SWAP` saves the old base under the number, `2 BASE !` switches to binary for the `.`, and `BASE !` puts the old base back.

The next episode looks inside a Forth: the return stack (`>R R> R@`), `EXECUTE`, tick, and `EXIT`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- `EMIT`, `CR` and `SPACE` print a character, a new line and a space; `SPACES` and `BL` are one line each to define.
- A string is two items on the stack, an address and a length; `TYPE` prints it, and `COUNT` unpacks a counted string.
- `BASE` is a variable; `HEX` and `DECIMAL` set it, and any base can be stored.
- Pictured numbers build text from the right: `<#`, then `#`, `#S`, `HOLD` and `SIGN`, then `#>` for `TYPE`.
- `.R` right-aligns a number in a field, which makes tables line up.
- A small Forth gets the rest of these words from a few lines each.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `EMIT` | `( c -- )` | print a character |
| `CR` | `( -- )` | start a new line |
| `SPACE` | `( -- )` | print a space |
| `SPACES` | `( n -- )` | print n spaces (defined here on COR24) |
| `BL` | `( -- 32 )` | the code for a space (defined here on COR24) |
| `TYPE` | `( a n -- )` | print n characters from a (defined here on COR24) |
| `."` | `( -- )` | print text up to the next quote, in a definition (Forthlet) |
| `S"` | `( -- a n )` | a string's address and length (Forthlet) |
| `CHAR` `[CHAR]` | `( "c" -- c )` | a character's code; `[CHAR]` inside a definition (Forthlet) |
| `COUNT` | `( a -- a+1 n )` | a counted string's text and length (Forthlet) |
| `BASE` | `( -- addr )` | the variable holding the number base |
| `HEX` `DECIMAL` | `( -- )` | set the base to 16, to 10 |
| `<#` | `( n -- n )` | start a pictured number |
| `#` | `( n -- n/base )` | add one digit |
| `#S` | `( n -- 0 )` | add the rest of the digits |
| `HOLD` | `( c -- )` | add a character |
| `SIGN` | `( n -- )` | add a minus sign if n is negative |
| `#>` | `( n -- a len )` | end, leaving the text for `TYPE` |
| `.R` | `( n w -- )` | print n right aligned in w columns |
| `U.` | `( u -- )` | print as unsigned (standard; not in these three) |
