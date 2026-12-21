---
layout: post
title: "Stack Languages #2: Words"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, dictionary, colon-definition, stack-effect, words, see, rot, nip, tuck, pick, factoring, video, teaching]
keywords: "Forth words, Forth dictionary, WORDS, colon definition, : ;, stack effect comment, SEE, ROT NIP TUCK, PICK, ?DUP, 2DUP 2DROP 2SWAP 2OVER, 1+ 1- 2* 2/, NEGATE ABS MAX MIN /MOD, factoring, redefining a word, fixing a word, FORGET, MARKER, interpreting and compiling, COR24 Forth, Forthlet, stack languages video series"
abstract: "Second in the Stack Languages series: words. Forth keeps its words in a dictionary, and WORDS lists them; a colon definition adds a new one, used like any other; a comment in parentheses gives its stack effect, and SEE shows what it was compiled from. Then more words for the stack (ROT, NIP, TUCK, PICK, ?DUP and the pair words), short ones for arithmetic, and the Forth habit of factoring: many small words, built from one another; and redefining a word, or fixing one. Every line is run on COR24 Forth, or on Forthlet where noted, with what it printed."
series: "Stack Languages"
series_part: 2
date: 2026-12-22 00:15:00 -0800
repo_urls:
  - url: "https://github.com/sw-embed/sw-cor24-forth"
    title: "sw-cor24-forth"
  - url: "https://github.com/sw-embed/web-sw-cor24-forth"
    title: "web-sw-cor24-forth"
  - url: "https://github.com/sw-vibe-coding/forthlet"
    title: "forthlet"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-21), Mike: "start the stack languages 2 draft". From X_eTaL-video lessons/sl-02-words/outline.md (saga step
     033-sl-02-words; drafted at 1e4aff6, updated 2026-12-21 to ce5eaa7: HYPOT2 renamed SUMSQ, scene 17 Fixing a word added; SUMSQ,
     the refixed SQUARE (9) and FORGET (?) rerun on COR24 Forth; Forthlet-WORDS.txt has no FORGET or MARKER; Reva's root context has hide; the stale CUBE example (18, 9, 18, then 27) rerun, Mike's note 2026-12-21) and docs/stack-languages-video-series-plan.md.
     Every COR24 Forth line here was rerun with X_eTaL-video scripts/forth.sh on sw-cor24-forth 0f89bc3 (forth-from-forth kernel):
     outputs match the outline, and the exercise answer prints 7. The four Forthlet lines (2SWAP, 2OVER, 2*, 2/) are the outline's,
     from Forthlet df1bfc1, not rerun here.
     Lead image: Mike's block-stack-majong-tiles.jpg (2026-12-21), teal background keyed out, 600px.
     Before publishing: the date is a guess (12/22); add video_url,
     video_title and the Video row once the video is public. The video title is "Words: Stack Languages #2" (title.txt, still untracked at ce5eaa7). -->

<img src="{{ '/assets/images/posts/block-stack-mahjong-tiles.webp' | relative_url }}" class="post-marker no-invert" alt="Mahjong tiles stacked in a pyramid, cream tiles with green bases, carved with characters, dots, bamboo, flowers and birds" style="width: 205px;">

The second episode of the stack languages series is about words. Everything in Forth is a word, and Forth keeps them in a dictionary. This episode lists the dictionary, adds new words to it, and looks inside them. Then it adds more words for moving values around the stack, a few short ones for arithmetic, and the habit Forth programmers are known for: building a program from many small words.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-02-words) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [forth-from-forth, a Forth Kernel That Rebuilds Itself](/2026/10/24/embedded-forth-from-forth/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The first episode](/2026/12/20/stack-languages-video-what-is-a-stack-language/) covered a stack, postfix, and the first words: `+ - * / MOD . .S DUP DROP SWAP OVER`. This one is about words themselves: listing the ones Forth knows, and defining new ones.

The words of this episode are `: ; ( \ WORDS SEE ROT NIP TUCK PICK ?DUP 2DUP 2DROP 2SWAP 2OVER 1+ 1- 2* 2/ NEGATE ABS MAX MIN /MOD`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed. Four lines ran on [Forthlet](https://github.com/sw-vibe-coding/forthlet) instead, and are marked.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The dictionary

Forth keeps its words in a dictionary. `WORDS` lists them, the newest first. In Forth everything is a word, even `:` and `IF`, and a word Forth does not know gets a question mark:

```
FOO              ?  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A new word

A colon starts a definition: the new word's name, then the words it runs. A semicolon ends it. The new word is used like any other:

```
: SQUARE DUP * ;      ok
5 SQUARE .        25  ok
```

After it, `WORDS` lists `SQUARE` first.

A comment in parentheses, `( n -- n*n )`, is by custom the word's stack effect: what it takes, then `--`, then what it leaves. A backslash comments to the end of the line.

```
: SQUARE ( n -- n*n ) DUP * ;      ok
6 SQUARE .        36  ok
```

`SEE` shows what a word was compiled from:

```
SEE SQUARE        DUP * ;
SEE IF            LIT 0BRANCH , HERE @ LIT 0 , ;
```

`IF` is itself a Forth word, defined in Forth: COR24 Forth's forth-from-forth kernel [builds most of its words in Forth](/2026/10/24/embedded-forth-from-forth/).

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## More stack words

`ROT`, `NIP` and `TUCK` move the top three items:

```
1 2 3 ROT .S      <3 >2 3 1  ok
1 2 NIP .S        <1 >2  ok
1 2 TUCK .S       <3 >2 1 2  ok
```

`ROT` brings the third item to the top, `NIP` drops the second, and `TUCK` copies the top under the second.

`PICK` copies the item n down, where 0 is the top. `?DUP` copies the top only when it is not zero:

```
10 20 30 2 PICK .S    <4 >10 20 30 10  ok
5 ?DUP .S             <2 >5 5  ok
0 ?DUP .S             <1 >0  ok
```

The words that start with 2 treat two items as one:

```
1 2 2DUP .S           <4 >1 2 1 2  ok
1 2 3 4 2DROP .S      <2 >1 2  ok
\ on Forthlet
1 2 3 4 2SWAP .S      <4 >3 4 1 2
1 2 3 4 2OVER .S      <6 >1 2 3 4 1 2
```

`2SWAP` and `2OVER` ran on Forthlet because COR24 Forth's, at the commit used here, leave the items in a different order.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Small arithmetic

Short words for common steps:

```
5 1+ .  5 1- .        6 4  ok
5 NEGATE .  -7 ABS .  -5 7  ok
3 8 MAX .  3 8 MIN .  8 3  ok
17 5 /MOD .S          <2 >2 3  ok
\ on Forthlet
5 2* .  9 2/ .        10 4
```

`/MOD` leaves the remainder, then the quotient on top: 17 is 3 fives and 2 over. `2*` and `2/` double and halve; COR24 Forth does not have them, so they ran on Forthlet.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Factoring

Forth programs are built from short words, each built from other short words:

```
: CUBE DUP SQUARE * ;      ok
3 CUBE .              27  ok
```

That is the Forth idiom: many small definitions, each keeping only two or three items on the stack. A word can also be a formula. The sum of two squares:

```
: SUMSQ ( a b -- a*a+b*b ) SQUARE SWAP SQUARE + ;
3 4 SUMSQ .           25  ok
```

Its stack, a word at a time:

| Word | The stack after |
|------|-----------------|
| `3` | `3` |
| `4` | `3 4` |
| `SQUARE` | `3 16` |
| `SWAP` | `16 3` |
| `SQUARE` | `16 9` |
| `+` | `25` |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Redefining

A new definition of a name hides the old one. Words defined before it keep using the old one:

```
: SQUARE DUP + ;      ok
3 SQUARE .            6  ok
3 CUBE .              27  ok
```

The new `SQUARE` doubles, but `CUBE` was compiled against the first `SQUARE`, and still cubes.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Fixing a word

A word defined wrong is fixed by defining it again, correctly. The newest definition wins, and the wrong one stays in the dictionary, hidden:

```
: SQUARE DUP + ;      ok
: SQUARE DUP * ;      ok
3 SQUARE .            9  ok
```

A word that uses the bad word keeps using it, though. Each word is compiled against the definitions it finds when it is defined, so a fix changes only the words defined after it. Here `CUBE` was built on the bad `SQUARE`:

```
: SQUARE DUP + ;      ok
: CUBE DUP SQUARE * ;      ok
3 CUBE .              18  ok
: SQUARE DUP * ;      ok
3 SQUARE .            9  ok
3 CUBE .              18  ok
: CUBE DUP SQUARE * ;      ok
3 CUBE .              27  ok
```

Fixing `SQUARE` does not fix `CUBE`: every word that uses a bad word has to be defined again too, after the fix.

Standard Forth can also take words out. `FORGET SQUARE`, from Forth-79 and Forth-83 and obsolescent now, removes the newest `SQUARE` and everything defined after it. `MARKER`, since ANS Forth in 1994, defines a word that, when run, removes everything defined after it. COR24 Forth and Forthlet have neither: to COR24 Forth, `FORGET` is an unknown word, `?`. Reva has `hide`, which makes the newest definition invisible, so the one before it is found again. The best habit is to keep words in a file, fix the file, and load it again from a fresh start.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Interpreting and compiling

The same words either run at once, or, between a colon and a semicolon, are compiled to run later:

```
2 3 + .               5  ok
: FIVE 2 3 + ;        ok
FIVE .                5  ok
SEE FIVE              LIT 2 LIT 3 + ;
```

Typed at the prompt, `2 3 +` adds at once. Inside a definition, the numbers are compiled as `LIT 2` and `LIT 3`, and `+` as a call to `+`, all to run when `FIVE` does.

The episode ends on the [live page](https://sw-embed.github.io/web-sw-cor24-forth/), defining `SQUARE` and using it. Every line above can be typed there.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Three Forths and the standard

The series uses three Forths: COR24 Forth, [reva-fork](https://github.com/softwarewrighter/reva-fork) (my fork of Reva Forth) and Forthlet. Each repository now lists the words a fresh start has:

| Forth | Its word list |
|-------|---------------|
| COR24 Forth | [cor24-forth-WORDS.txt](https://github.com/sw-embed/web-sw-cor24-forth/blob/main/docs/cor24-forth-WORDS.txt), each tab of the live page |
| Reva-fork | [Reva-fork-WORDS.txt](https://github.com/softwarewrighter/reva-fork/blob/dev/docs/Reva-fork-WORDS.txt), by context |
| Forthlet | [Forthlet-WORDS.txt](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/Forthlet-WORDS.txt) |

The standard is ANS Forth, from 1994 ([section 6, the core words](https://www.taygeta.com/forth/dpans6.htm)), now [Forth 2012](https://forth-standard.org/standard/core): 133 CORE words, which every standard Forth has, and 49 CORE EXT words, which it may have. Here is how many of them each Forth has:

| | COR24 Forth | Reva-fork | Forthlet |
|---|--:|--:|--:|
| Words at start | 126 | 601 | 261 |
| CORE (of 133) | 80 | 93 | 98 |
| CORE EXT (of 49) | 10 | 21 | 16 |
| Words not in either | 36 | 487 | 147 |

COR24 Forth counts the default tab, forth-from-forth. Reva-fork counts every context but its x86 assembler (367 of its words are in the root context, searched first). Names are compared without case, since Reva's are lowercase.

- **All three** have 76 of the standard words. None has pictured number output (`<# # #S #> HOLD SIGN`), double-cell arithmetic (`S>D M* UM* UM/MOD FM/MOD`), `U.`, `+LOOP`, `ABORT"` or `WITHIN`: 44 standard words in all. All three add `.S`, `SEE`, `WORDS`, `-ROT`, `>NAME`, `RP@` and `BYE`.
- **COR24 Forth** is the smallest, a kernel built up from a few primitives such as `NAND`, `SP@` and `RP@`. It has no strings or text output yet (`." TYPE S"`), and no `DOES>`, `POSTPONE`, `LITERAL`, `LEAVE` or `CELLS`. Its own words are the kernel's tools, like `SEE` and `DUMP-ALL`, and the board's switch and LED, `SW?` and `LED!`.
- **Reva-fork** has the most words, many under its own names: no `BEGIN UNTIL`, `0=`, `EXIT`, `RECURSE`, `IMMEDIATE` or `POSTPONE`, but `again`, `while` and `repeat`, `0if`, `0;`, `not`, `;;` and `macro`. Only it has `CASE OF ENDOF ENDCASE`, `TRUE FALSE`, `LEAVE`, `FILL`, `SPACES`, `.R` and `*/`. It adds files, strings, contexts, packages and an assembler.
- **Forthlet** has the most of the standard. Only it has `POSTPONE`, `COMPILE,`, `EVALUATE`, `S"`, `CHAR`, `[CHAR]`, `>BODY`, `LSHIFT` and `RSHIFT`. It lacks `INVERT`, `*/`, `LEAVE`, `+LOOP` and `CASE`, and adds `CATCH THROW`, files, `INCLUDE` and tuples.

<details markdown="1">
<summary>Every CORE and CORE EXT word, in each Forth (✓ has it, · does not; a Reva word outside the root context names its context)</summary>

#### CORE

| Word | COR24 Forth | Reva-fork | Forthlet |
|---|:-:|:-:|:-:|
| `!` | ✓ | ✓ | ✓ |
| `#` | · | · | · |
| `#>` | · | · | · |
| `#S` | · | · | · |
| `'` | ✓ | ✓ | ✓ |
| `(` | ✓ | ✓ | ✓ |
| `*` | ✓ | ✓ | ✓ |
| `*/` | · | ✓ | · |
| `*/MOD` | · | · | · |
| `+` | ✓ | ✓ | ✓ |
| `+!` | · | ✓ | ✓ |
| `+LOOP` | · | · | · |
| `,` | ✓ | ✓ | ✓ |
| `-` | ✓ | ✓ | ✓ |
| `.` | ✓ | ✓ | ✓ |
| `."` | · | ✓ | ✓ |
| `/` | ✓ | ✓ | ✓ |
| `/MOD` | ✓ | ✓ | ✓ |
| `0<` | ✓ | · | ✓ |
| `0=` | ✓ | · | ✓ |
| `1+` | ✓ | ✓ | ✓ |
| `1-` | ✓ | ✓ | ✓ |
| `2!` | · | ✓ | · |
| `2*` | · | ✓ | ✓ |
| `2/` | · | ✓ | ✓ |
| `2@` | · | ✓ | · |
| `2DROP` | ✓ | ✓ | ✓ |
| `2DUP` | ✓ | ✓ | ✓ |
| `2OVER` | ✓ | ✓ | ✓ |
| `2SWAP` | ✓ | ✓ | ✓ |
| `:` | ✓ | ✓ | ✓ |
| `;` | ✓ | ✓ | ✓ |
| `<` | ✓ | ✓ | ✓ |
| `<#` | · | · | · |
| `=` | ✓ | ✓ | ✓ |
| `>` | ✓ | ✓ | ✓ |
| `>BODY` | · | · | ✓ |
| `>IN` | · | ✓ (~sys) | · |
| `>NUMBER` | · | · | · |
| `>R` | ✓ | ✓ | ✓ |
| `?DUP` | ✓ | ✓ | ✓ |
| `@` | ✓ | ✓ | ✓ |
| `ABORT` | · | · | · |
| `ABORT"` | · | · | · |
| `ABS` | ✓ | ✓ | ✓ |
| `ACCEPT` | · | ✓ (~io) | · |
| `ALIGN` | · | ✓ | · |
| `ALIGNED` | · | ✓ | · |
| `ALLOT` | ✓ | ✓ | ✓ |
| `AND` | ✓ | ✓ | ✓ |
| `BASE` | ✓ | ✓ | ✓ |
| `BEGIN` | ✓ | · | ✓ |
| `BL` | · | · | · |
| `C!` | ✓ | ✓ | ✓ |
| `C,` | ✓ | · | ✓ |
| `C@` | ✓ | ✓ | ✓ |
| `CELL+` | · | ✓ | ✓ |
| `CELLS` | · | ✓ | ✓ |
| `CHAR` | · | · | ✓ |
| `CHAR+` | · | · | · |
| `CHARS` | · | · | · |
| `CONSTANT` | ✓ | ✓ | ✓ |
| `COUNT` | · | ✓ (~strings) | ✓ |
| `CR` | ✓ | ✓ (~io) | ✓ |
| `CREATE` | ✓ | ✓ | ✓ |
| `DECIMAL` | ✓ | ✓ | ✓ |
| `DEPTH` | ✓ | ✓ (~util) | ✓ |
| `DO` | ✓ | ✓ | ✓ |
| `DOES>` | · | ✓ | ✓ |
| `DROP` | ✓ | ✓ | ✓ |
| `DUP` | ✓ | ✓ | ✓ |
| `ELSE` | ✓ | ✓ | ✓ |
| `EMIT` | ✓ | ✓ (~io) | ✓ |
| `ENVIRONMENT?` | · | · | · |
| `EVALUATE` | · | · | ✓ |
| `EXECUTE` | ✓ | ✓ | ✓ |
| `EXIT` | ✓ | · | ✓ |
| `FILL` | · | ✓ | · |
| `FIND` | ✓ | ✓ | ✓ |
| `FM/MOD` | · | · | · |
| `HERE` | ✓ | ✓ | ✓ |
| `HOLD` | · | · | · |
| `I` | ✓ | ✓ | ✓ |
| `IF` | ✓ | ✓ | ✓ |
| `IMMEDIATE` | ✓ | · | ✓ |
| `INVERT` | ✓ | ✓ | · |
| `J` | ✓ | ✓ | ✓ |
| `KEY` | ✓ | ✓ (~io) | ✓ |
| `LEAVE` | · | ✓ | · |
| `LITERAL` | · | ✓ | ✓ |
| `LOOP` | ✓ | ✓ | ✓ |
| `LSHIFT` | · | · | ✓ |
| `M*` | · | · | · |
| `MAX` | ✓ | ✓ | ✓ |
| `MIN` | ✓ | ✓ | ✓ |
| `MOD` | ✓ | ✓ | ✓ |
| `MOVE` | · | ✓ | ✓ |
| `NEGATE` | ✓ | ✓ | ✓ |
| `OR` | ✓ | ✓ | ✓ |
| `OVER` | ✓ | ✓ | ✓ |
| `POSTPONE` | · | · | ✓ |
| `QUIT` | ✓ | · | ✓ |
| `R>` | ✓ | ✓ | ✓ |
| `R@` | ✓ | ✓ | ✓ |
| `RECURSE` | ✓ | · | ✓ |
| `REPEAT` | ✓ | ✓ | ✓ |
| `ROT` | ✓ | ✓ | ✓ |
| `RSHIFT` | · | · | ✓ |
| `S"` | · | · | ✓ |
| `S>D` | · | · | · |
| `SIGN` | · | · | · |
| `SM/REM` | · | ✓ | · |
| `SOURCE` | · | · | · |
| `SPACE` | ✓ | ✓ (~io) | ✓ |
| `SPACES` | · | ✓ (~io) | · |
| `STATE` | ✓ | ✓ (~sys) | ✓ |
| `SWAP` | ✓ | ✓ | ✓ |
| `THEN` | ✓ | ✓ | ✓ |
| `TYPE` | · | ✓ (~io) | ✓ |
| `U.` | · | · | · |
| `U<` | · | ✓ | · |
| `UM*` | · | · | · |
| `UM/MOD` | · | · | · |
| `UNLOOP` | ✓ | ✓ | ✓ |
| `UNTIL` | ✓ | · | ✓ |
| `VARIABLE` | ✓ | ✓ | ✓ |
| `WHILE` | ✓ | ✓ | ✓ |
| `WORD` | ✓ | · | ✓ |
| `XOR` | ✓ | ✓ | ✓ |
| `[` | ✓ | ✓ | ✓ |
| `[']` | ✓ | ✓ | ✓ |
| `[CHAR]` | · | · | ✓ |
| `]` | ✓ | ✓ | ✓ |

#### CORE EXT

| Word | COR24 Forth | Reva-fork | Forthlet |
|---|:-:|:-:|:-:|
| `.(` | · | · | ✓ |
| `.R` | · | ✓ | · |
| `0<>` | · | · | · |
| `0>` | · | · | · |
| `2>R` | · | · | · |
| `2R>` | · | · | · |
| `2R@` | · | · | · |
| `:NONAME` | ✓ | · | ✓ |
| `<>` | ✓ | ✓ | ✓ |
| `?DO` | ✓ | ✓ | ✓ |
| `ACTION-OF` | · | · | · |
| `AGAIN` | ✓ | ✓ | ✓ |
| `BUFFER:` | · | · | · |
| `C"` | · | · | · |
| `CASE` | · | ✓ | · |
| `COMPILE,` | · | · | ✓ |
| `DEFER` | · | ✓ | ✓ |
| `DEFER!` | · | · | · |
| `DEFER@` | · | · | · |
| `ENDCASE` | · | ✓ | · |
| `ENDOF` | · | ✓ | · |
| `ERASE` | · | · | · |
| `FALSE` | · | ✓ | · |
| `HEX` | ✓ | ✓ | ✓ |
| `HOLDS` | · | · | · |
| `IS` | · | ✓ | ✓ |
| `MARKER` | · | · | · |
| `NIP` | ✓ | ✓ | ✓ |
| `OF` | · | ✓ | · |
| `PAD` | · | ✓ | · |
| `PARSE` | · | ✓ | · |
| `PARSE-NAME` | · | · | · |
| `PICK` | ✓ | ✓ | ✓ |
| `REFILL` | · | · | · |
| `RESTORE-INPUT` | · | · | · |
| `ROLL` | ✓ | · | ✓ |
| `S\"` | · | · | · |
| `SAVE-INPUT` | · | · | · |
| `SOURCE-ID` | · | · | · |
| `TO` | · | ✓ | ✓ |
| `TRUE` | · | ✓ | · |
| `TUCK` | ✓ | ✓ | ✓ |
| `U.R` | · | · | · |
| `U>` | · | ✓ | · |
| `UNUSED` | · | · | · |
| `VALUE` | · | ✓ | ✓ |
| `WITHIN` | · | · | · |
| `[COMPILE]` | · | · | · |
| `\` | ✓ | · | ✓ |

</details>

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

A colon definition adds a word to the dictionary, and the new word is used like any other. A comment gives its stack effect, and `SEE` shows what it was compiled from. `ROT`, `NIP`, `TUCK`, `PICK`, `?DUP` and the pair words rearrange the stack, and short words like `1+` and `/MOD` do common arithmetic. Forth programs are many small words, built from one another.

Before the next episode, define `AVERAGE ( a b -- n )`, the average of two numbers, and try `4 10 AVERAGE .`; it should print 7. One answer:

```
: AVERAGE ( a b -- n ) + 2 / ;      ok
4 10 AVERAGE .        7  ok
```

The next episode takes up flags and decisions: comparisons, true and false, and `IF ELSE THEN`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- Everything in Forth is a word, kept in a dictionary; `WORDS` lists it, newest first.
- `: NAME ... ;` defines a word; a `( before -- after )` comment gives its stack effect.
- `SEE` shows what a word was compiled from; `IF` is a Forth word too.
- A redefined word hides the old one, but words compiled earlier keep the old one.
- Between `:` and `;`, words are compiled to run later; outside, they run at once.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `ROT` | `( a b c -- b c a )` | bring the third to the top |
| `NIP` | `( a b -- b )` | drop the second |
| `TUCK` | `( a b -- b a b )` | copy the top under the second |
| `PICK` | `( ... n -- ... x )` | copy the item n down (0 is the top) |
| `?DUP` | `( a -- a a \| 0 )` | copy the top if it is not zero |
| `2DUP` | `( a b -- a b a b )` | copy the top pair |
| `2DROP` | `( a b -- )` | drop the top pair |
| `2SWAP` | `( a b c d -- c d a b )` | trade the top two pairs |
| `2OVER` | `( a b c d -- a b c d a b )` | copy the second pair over the top |
| `1+` `1-` | `( n -- n' )` | add or subtract 1 |
| `2*` `2/` | `( n -- n' )` | double, halve |
| `NEGATE` `ABS` | `( n -- n' )` | change the sign, the absolute value |
| `MAX` `MIN` | `( a b -- n )` | the larger, the smaller |
| `/MOD` | `( a b -- remainder quotient )` | divide, keeping both |
