---
layout: post
title: "Stack Languages #5: Memory and Data"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, reva, memory, variables, constants, arrays, dictionary, video, teaching]
keywords: "Forth memory, Forth VARIABLE, Forth CONSTANT, fetch and store, ! @ +!, HERE, comma, C, ALLOT, CREATE, CELLS, CELL+, C@ C!, FILL, MOVE, Forth arrays, Forth dictionary, COR24 Forth, Forthlet, Reva, stack languages video series"
abstract: "Fifth in the Stack Languages series: memory and data. VARIABLE names an address, store and fetch write and read it, and plus store adds to it; CONSTANT names a number; HERE, comma and ALLOT grow the dictionary; CREATE names a place in memory; CELLS and CELL+ count in stack items, and C@ and C! work a byte at a time; FILL and MOVE set and copy whole stretches. Then an array word, and why a Forth program uses few variables. Every line is run on COR24 Forth, or on Forthlet or Reva where noted, with what it printed."
series: "Stack Languages"
series_part: 5
date: 2026-12-24 00:20:00 -0800
video_url: "https://www.youtube.com/watch?v=gguaE702F9M"
video_title: "Memory and Data: Stack Languages #5"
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

<!-- DRAFT (2026-12-23, for Thursday 12/24). Mike: "start next SL draft for tomorrows -video repo on SL 5, use
     block-defier-stacks.jpg". From X_eTaL-video lessons/sl-05-memory/outline.md at 2b0efca (lesson built; title.txt and
     description.txt at 800e601 checked: they match, outline unchanged). Every COR24 line rerun with scripts/forth.sh (sw-cor24-forth 0f89bc3), each section in a fresh
     session, as the outline ran them: all output matched, addresses included. Reva (reva-fork 14e9ccb) FILL/MOVE and Forthlet
     (50073ab) CREATE and 2 CELLS rerun: matched. The SUM exercise answer is ours, run on COR24 (60; DATA 2 SUM gives 30).
     Lead image: Mike's block-defier-stacks.jpg (2026-12-23), 600px, as is, no-invert. Dated 00:20 so it sits above TBT #16 (00:15).
     Video gguaE702F9M added 2026-12-24. -->

<img src="{{ '/assets/images/posts/block-defier-stacks.webp' | relative_url }}" class="post-marker no-invert" alt="A floating island village at night under a full moon like a wheel of cheese: stone cottages with lit windows, stacks of teacups and bowls, piles of gold coins, and a trail of coins rising toward the moon, with roots dripping from the island's underside" style="width: 300px;">

The fifth episode of the stack languages series is about memory and data. Until now everything lived on the stack. Now a word can name a place in memory, store a number there and fetch it back, and the dictionary itself turns out to be memory that grows as you add to it. An array is an address plus an index times the size of a cell.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Memory and Data: Stack Languages #5](https://www.youtube.com/watch?v=gguaE702F9M)<br>[![Video](https://img.youtube.com/vi/gguaE702F9M/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=gguaE702F9M) |
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet), [reva-fork](https://github.com/softwarewrighter/reva-fork), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/sl-05-memory) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [Words](/2026/12/21/stack-languages-video-words/), [Flags and Decisions](/2026/12/22/stack-languages-video-flags/), [Loops and Recursion](/2026/12/23/stack-languages-video-loops/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The last episode](/2026/12/23/stack-languages-video-loops/) was about loops and recursion. This one is about memory: naming it, reading it, writing it, and making more of it.

The words of this episode are `VARIABLE ! @ +! CONSTANT HERE , C, ALLOT CREATE CELLS CELL+ C@ C! FILL MOVE`. Every line below was typed into COR24 Forth, and what follows it is what Forth printed. COR24 Forth lacks `+! CELLS CELL+ FILL MOVE`, so the first three are defined here from smaller words, and `FILL` and `MOVE` run on Reva, which spells them in lower case. `CREATE` with comma runs on Forthlet. Those lines are marked.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## VARIABLE, store and fetch

`VARIABLE X` makes a word, `X`, that leaves an address on the stack. `!` (store) takes a number and an address and puts the number there; `@` (fetch) takes an address and leaves the number found there:

```
VARIABLE X  X .      7118  ok
5 X !  X @ .      5  ok
```

The address, 7118, is wherever the dictionary had reached; yours may differ. A word at a time, `5 X !` leaves `5`, then `5 7118`, then nothing; `X @` leaves `7118`, then `5`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Plus store, a counter

Standard Forth has `+!`, which adds a number to what a variable holds. COR24 Forth does not, so define it from fetch and store:

```
: +! ( n a -- ) DUP @ ROT + SWAP ! ;      ok
VARIABLE HITS  0 HITS !      ok
1 HITS +!  1 HITS +!  HITS @ .      2  ok
```

`DUP @` fetches the old value and keeps the address, `ROT +` brings n up and adds it, and `SWAP !` stores the sum back.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## CONSTANT

A constant is a name for a number that does not change. It leaves the number itself, not an address, so there is no fetch:

```
365 CONSTANT DAYS  DAYS .      365  ok
DAYS 7 / .      52  ok
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## HERE, comma and ALLOT

The dictionary is memory, and it grows as words and data are added. Standard `HERE` leaves the next free address. In COR24 Forth, `HERE` is the variable that holds it, so `HERE @` leaves it. Comma adds one cell (three bytes on COR24), `C,` one byte, and `ALLOT` any number of bytes:

```
HERE @ .      7098  ok
7 , HERE @ .      7101  ok
65 C, HERE @ .      7102  ok
10 ALLOT HERE @ .      7112  ok
```

Each line moves the next free address on by what it added: 3 bytes, 1 byte, then 10.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## CREATE

Standard `CREATE` makes a word that leaves the address of what follows it: a named place in memory, filled with comma. On Forthlet:

```
CREATE X 3 , 4 , X CELL+ @ .      4
```

In COR24 Forth, `CREATE` makes only the bare header of a word, and `VARIABLE` is built from it; `SEE VARIABLE` shows `CREATE` first:

```
SEE VARIABLE      CREATE ,DOCOL HERE @ LIT 9 + LIT LIT , , LIT EXIT , LIT 0 , ;
```

So in COR24 Forth an array is a variable with more memory allotted after it, as below.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## CELLS and CELL+

A cell is the size of one stack item: three bytes on COR24, a 24-bit CPU, and four on Forthlet and Reva (`2 CELLS .` prints 8 on Forthlet). `CELLS` turns a count of cells into bytes, and `CELL+` steps an address to the next cell. COR24 Forth lacks both, so:

```
: CELLS ( n -- n*3 ) 3 * ;      ok
: CELL+ ( a -- a+3 ) 3 + ;      ok
2 CELLS .      6  ok
100 CELL+ .      103  ok
```

Writing `CELLS` instead of `3 *` keeps a program right on a Forth whose cells are another size.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## C@ and C!, bytes

`C@` and `C!` are fetch and store a byte at a time. A variable has room for three bytes on COR24, so two characters fit:

```
VARIABLE W  65 W C!  66 W 1+ C!      ok
W C@ .  W 1+ C@ .      65 66  ok
W C@ EMIT  W 1+ C@ EMIT      AB ok
```

65 and 66 are the character codes for A and B, and `EMIT` prints a code as its character.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## FILL and MOVE

`FILL ( addr n byte -- )` sets n bytes to one value, and `MOVE ( from to n -- )` copies n bytes. On Reva:

```
create buf 8 allot  buf 8 42 fill  buf 8 type      ********
create a 1 , 2 , 3 ,  create b 3 cells allot
a b 3 cells move  b 2 cells + @ .      3
```

42 is the code for an asterisk, and `type` prints the eight bytes as text. The second example copies three cells from `a` to `b`, then fetches b's third cell.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## An array word

Room for three cells, and a word that turns an index into an address:

```
: CELLS ( n -- n*3 ) 3 * ;      ok
VARIABLE DATA  2 CELLS ALLOT      ok
: TH ( i a -- a' ) SWAP CELLS + ;      ok
10 0 DATA TH !  20 1 DATA TH !  30 2 DATA TH !      ok
1 DATA TH @ .      20  ok
```

`VARIABLE` gives the first cell and `ALLOT` the other two. `0 DATA TH` is DATA's own address, and `1 DATA TH` is three bytes past it. Nothing checks the index: `3 DATA TH !` would write past the end, over whatever comes next in the dictionary.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Few variables

A Forth program uses few variables. The stack comes first: a word takes its inputs from the stack and leaves its results there, which makes it easy to test by typing. A variable is for state that has to last between words, such as a counter or a setting.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

`VARIABLE` names an address, fetch and store read and write it, and `CONSTANT` names a number. `HERE`, comma and `ALLOT` grow the dictionary, and an array is an address plus an index times the cell size.

Before the next episode, define `SUM ( a n -- sum )`, which adds the first n cells of an array. With the array above, `DATA 3 SUM .` should print 60. One answer:

```
: SUM ( a n -- sum ) 0 SWAP 0 DO OVER I SWAP TH @ + LOOP NIP ;      ok
DATA 3 SUM .      60  ok
DATA 2 SUM .      30  ok
```

The address stays under the running sum: `OVER I SWAP TH` makes the address of cell I, `@ +` adds it in, and `NIP` drops the address at the end.

The next episode takes up text and numbers: `EMIT CR TYPE ." S"`, number bases, and formatted output.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- `VARIABLE` makes a word that leaves an address; `!` stores, `@` fetches, `+!` adds.
- `CONSTANT` makes a word that leaves its number.
- The dictionary is memory: `HERE` is its next free address, and comma, `C,` and `ALLOT` add to it.
- A cell is one stack item, three bytes on COR24 and four on Forthlet and Reva; `CELLS` and `CELL+` hide the size.
- An array is an address plus an index times the cell size, and Forth does not check the index.
- Keep data on the stack; use a variable for state that lasts.

| Word | Stack effect | What it does |
|------|--------------|--------------|
| `VARIABLE` | `( "name" -- )` | make a word that leaves the address of one cell |
| `!` | `( n addr -- )` | store n at addr |
| `@` | `( addr -- n )` | fetch the cell at addr |
| `+!` | `( n addr -- )` | add n to the cell at addr (defined here on COR24) |
| `CONSTANT` | `( n "name" -- )` | make a word that leaves n |
| `HERE` | `( -- addr )` | the next free address (on COR24, a variable: `HERE @`) |
| `,` | `( n -- )` | add a cell to the dictionary |
| `C,` | `( c -- )` | add a byte |
| `ALLOT` | `( n -- )` | add n bytes |
| `CREATE` | `( "name" -- )` | make a word that leaves the address after it (COR24: a bare header) |
| `CELLS` | `( n -- bytes )` | n cells in bytes (defined here on COR24) |
| `CELL+` | `( addr -- addr' )` | the next cell's address (defined here on COR24) |
| `C@` `C!` | `( addr -- c )` `( c addr -- )` | fetch, store a byte |
| `FILL` | `( addr n c -- )` | set n bytes to c (Reva) |
| `MOVE` | `( from to n -- )` | copy n bytes (Reva) |
