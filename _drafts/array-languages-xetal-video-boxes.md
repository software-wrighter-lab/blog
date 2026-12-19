---
layout: post
title: "Array Languages #42: Arrays of Arrays in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, boxes, nested-arrays, enclose, disclose, each, map, mix, enlist, partition, words, outer-product, word-count, doc-tests, types, video, teaching]
keywords: "X_eTaL boxes, arrays of arrays, nested arrays, enclose, disclose, each, map, ragged results, mix, enlist, partition, split a text into words, tally disclose each, rank error, doc tests, xetal type, higher rank, rank 3, nested boxes, README, word count, most common words, outer product, table, unique, indexOf, grade, array languages video series"
abstract: "Forty-second in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL takes up arrays of arrays, boxes and how to open them. It starts where the last episode left off, with the users as a list of boxes, and is run after every step: how many boxes and what one holds, the error for opening many at once, making boxes, each with a train (3 5 3), map for results of different lengths, mix and enlist to make it flat again (mix also raises a matrix of boxes to rank three), and partition to cut a text into words. Then a small program, words.xtl, gives the length of every word of a text and the longest; and a second, common.xtl, cuts the README of X_eTaL into lines of words, boxes two deep, and finds its most common long words with an outer product, in a quarter of a second where counting one word at a time took twelve."
series: "Array Languages"
series_part: 42
date: 2026-12-19 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=U_9_-nRSwvU"
video_title: "Arrays of Arrays in X_eTaL: Array Languages #22"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-18), Mike: "prepare a draft for the video in the series; outline in progress, image in progress, just a placeholder for now,
     planned for publication tomorrow"; 2026-12-19: "check -video for updated outline"; lead image block-escher-array-of-arrays.jpg.
     Written from X_eTaL-video lessons/al-18-boxes, UNCOMMITTED in Mike's checkout on 2026-12-19 12:59 (outline.md, lesson.mjs, lesson.json,
     stages 01-08 and 02-wrong, words.xtl, next/). Every block rendered with X_eTaL-video's bin/xetal render; every step run at the pin
     530594b8 (02-wrong exits 1, error[rank]; the rest 0); words.xtl: doc test 1 passed, lint clean, 20 lines; stage 08 = words.xtl.
     The mix rows are shown with their trailing spaces trimmed, as the video's panel does.
     Lead image: Mike's block-escher-a-of-a-green.jpg (Dropbox; replaced the white-paper block-escher-array-of-arrays.jpg), green keyed to transparency (k=1.7, despilled), trimmed, 800px WebP, no-invert.
     UPDATED 2026-12-19 from X_eTaL-video 87c6c58 (higher rank 09/09b; the README: 10, 11, common.xtl = stage 12, outline 10a-b, 15a-f), each run at the pin;
     common.xtl doc test passed, lint clean, 6135 words and the same top eight; the each version gave the same counts in 12.3 s here, the table 0.25 s.
     Video U_9_-nRSwvU. TODO: Mike's go. -->

<img src="{{ '/assets/images/posts/block-escher-array-of-arrays.webp' | relative_url }}" class="post-marker no-invert" alt="A pencil drawing of a great cube built of smaller open cubes, each a lattice of still smaller cubes, with a cube of cubes nested inside it, shown in an impossible-looking cutaway" style="width: 205px;">

The latest episode of my video series on array programming is about arrays of arrays: boxes, and how to open them. Last time, a list of users came out of a data file as boxes, each holding a text. This time the boxes are counted, opened, made, mapped over and flattened again, and a text is cut into words, one box each. A small program finds how long each word is, and the longest. Then a real file: the README of X_eTaL, cut into lines of words, and its most common long words, counted all at once. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Arrays of Arrays in X_eTaL: Array Languages #22](https://www.youtube.com/watch?v=U_9_-nRSwvU)<br>[![Video](https://img.youtube.com/vi/U_9_-nRSwvU/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=U_9_-nRSwvU) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | [words.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-18-boxes/words.xtl) (as typed), [common.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-18-boxes/common.xtl), [the steps](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-18-boxes/stages), [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Tuples and Data Files in X_eTaL](/2026/12/18/array-languages-xetal-video-tuples-xtln/), [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/), [Your First X_eTaL Program](/2026/12/16/array-languages-xetal-video-first-program/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A list of boxes

Each step is a small file, run with `xetal run`. The users from last time are three names of different lengths, so each is held in a box:

```xetal
w ← "ada" "grace" "ken"
w
```

```
┌→────────────────────┐
│ ┌→──┐ ┌→────┐ ┌→──┐ │
│ │ada│ │grace│ │ken│ │
│ └───┘ └─────┘ └───┘ │
└∊────────────────────┘
```

The frames show it: an arrow along the top for a list, and `∊` at the bottom of the outer frame for a list of boxes.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## How many, and what is inside

`t̲ally`{:.language-xetal} counts the boxes. `s̲elect`{:.language-xetal} picks one (counting from 1), and `d̲isclose`{:.language-xetal} opens it, so counting again counts its letters:

```xetal
w ← "ada" "grace" "ken"
t̲ally w
d̲isclose 2 s̲elect w
t̲ally d̲isclose 2 s̲elect w
```

```
3
grace
5
```

`d̲isclose`{:.language-xetal} opens one box at a time. Give it the whole list, and X_eTaL says so:

```xetal
w ← "ada" "grace" "ken"
d̲isclose w
```

```
error[rank]: d_isclose opens one box, got shape 3
 --> s.xtl:2:1
  |
2 | d_isclose w
  | ^^^^^^^^^^^
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Making boxes

`e̲nclose`{:.language-xetal} puts an array in a box, and `c̲at`{:.language-xetal} joins two boxes into a list of two items, each a whole list of numbers:

```xetal
b ← (e̲nclose 1 2) c̲at e̲nclose 3 4 5
b
```

```
┌→──────────────┐
│ ┌→──┐ ┌→────┐ │
│ │1 2│ │3 4 5│ │
│ └~──┘ └~────┘ │
└∊──────────────┘
```

Here `~` at the bottom of an inner frame marks numbers.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Each

To count the letters of every name, open each box and count. The train `'[t̲ally d̲isclose]`{:.language-xetal} does both, and `e̲ach`{:.language-xetal} applies it to every item:

```xetal
w ← "ada" "grace" "ken"
'[t̲ally d̲isclose] e̲ach w
```

```
3 5 3
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Ragged results

`e̲ach`{:.language-xetal} wants one value for each item. When the results have different lengths, `m̲ap`{:.language-xetal} boxes every one:

```xetal
'r̲ange m̲ap 1 2 3
```

```
┌→──────────────────┐
│ ┌→┐ ┌→──┐ ┌→────┐ │
│ │1│ │1 2│ │1 2 3│ │
│ └~┘ └~──┘ └~────┘ │
└∊──────────────────┘
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Back to flat

Two ways back to a flat array. `m̲ix`{:.language-xetal} makes the names a 3 by 5 matrix of characters, padding the shorter ones with spaces (with 0 for numbers); `e̲nlist`{:.language-xetal} runs them all together:

```xetal
w ← "ada" "grace" "ken"
m̲ix w
e̲nlist w
```

```
ada
grace
ken
adagraceken
```

Boxes can sit in a matrix too. Here, two rows of three, each box a range of a different length; the `↓` on the left of the frame marks the leading axis:

```xetal
2 3 r̲eshape 'r̲ange m̲ap 1 2 3 4 5 6
```

```
┌→────────────────────────────────────┐
↓ ┌→┐       ┌→──┐       ┌→────┐       │
│ │1│       │1 2│       │1 2 3│       │
│ └~┘       └~──┘       └~────┘       │
│ ┌→──────┐ ┌→────────┐ ┌→──────────┐ │
│ │1 2 3 4│ │1 2 3 4 5│ │1 2 3 4 5 6│ │
│ └~──────┘ └~────────┘ └~──────────┘ │
└∊────────────────────────────────────┘
```

Mix raises the rank. The matrix of boxes has shape 2 by 3; mixed, it is one array of rank three, 2 by 3 by 6 for the longest range, with the shorter ones padded with zeros:

```xetal
b ← 2 3 r̲eshape 'r̲ange m̲ap 1 2 3 4 5 6
s̲hape b
s̲hape m̲ix b
```

```
2 3
2 3 6
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Words

`p̲artition`{:.language-xetal} cuts an array where a mask says. The mask here marks every character that is not a space; each run of ones is a word, and each word goes in its own box:

```xetal
ᵘw̲ords ← { t → (t ≠ f̲irst " ") p̲artition t }
ᵘw̲ords "arrays of arrays are boxes"
```

```
┌→─────────────────────────────────────┐
│ ┌→─────┐ ┌→─┐ ┌→─────┐ ┌→──┐ ┌→────┐ │
│ │arrays│ │of│ │arrays│ │are│ │boxes│ │
│ └──────┘ └──┘ └──────┘ └───┘ └─────┘ │
└∊─────────────────────────────────────┘
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A program: words.xtl

The pieces make a small program. `ᵘl̲engths`{:.language-xetal} is the train from before, applied to the words. `ᵘl̲ongest`{:.language-xetal} finds where the largest length is, with `w̲here`{:.language-xetal} and `'m̲ax r̲/`{:.language-xetal}, and opens that word. The text comes from the command line:

```
$ ./words.xtl "arrays of arrays are boxes"
6 2 6 3 5
arrays
```

Two words have six letters; the longest is the first of them. The example in the comment of `ᵘw̲ords`{:.language-xetal} is a doc test, and it passes:

```
$ xetal doc --test words.xtl
doc tests in words.xtl: 1 example
u:w_ords >> t_ally u:w_ords "arrays of arrays" ... ok
doc test result: ok. 1 passed; 0 failed
```

And the types, none written: the words are boxed texts, the lengths whole numbers, and the longest one text.

```
$ xetal type words.xtl
u:w_ords : Char -> Box Char
u:l_engths : Char -> Int
u:l_ongest : Char -> Char
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A real file

Now a real file: the [README of X_eTaL](https://github.com/softwarewrighter/X_eTaL/blob/530594b8/README.md), at the version the videos use. `⎕N̲GET`{:.language-xetal} gives its whole text, and `p̲artition`{:.language-xetal} on the newlines cuts it into lines; the empty ones are left out, so 614 of its 705 lines have text in them:

```xetal
t ← ⎕N̲GET "README.md"
l ← (t ≠ f̲irst "\n") p̲artition t
t̲ally l
```

```
614
```

Then `m̲ap`{:.language-xetal} cuts every line into words. Each line becomes a box of word boxes, so the boxes are nested two deep. A word is now a run of letters, digits and underscores, so `m̲ember?`{:.language-xetal} marks them and the punctuation falls away. Here is line 14, opened: "readability, tooling, and machine learning?" without its commas or its question mark:

```xetal
letters ← "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
ᵘw̲ords ← { t → (t m̲ember? letters) p̲artition t }
t ← ⎕N̲GET "README.md"
l ← (t ≠ f̲irst "\n") p̲artition t
lw ← '[ᵘw̲ords d̲isclose] m̲ap l
d̲isclose 14 s̲elect lw
```

```
┌→───────────────────────────────────────────────────┐
│ ┌→──────────┐ ┌→──────┐ ┌→──┐ ┌→──────┐ ┌→───────┐ │
│ │readability│ │tooling│ │and│ │machine│ │learning│ │
│ └───────────┘ └───────┘ └───┘ └───────┘ └────────┘ │
└∊───────────────────────────────────────────────────┘
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The most common words

A second program, common.xtl, finds the most common long words of a file. It takes all the words, then only those longer than four letters. `u̲nique`{:.language-xetal} gives each word once, and `i̲ndexOf`{:.language-xetal} numbers every word by its place among them. `t̲able`{:.language-xetal}, an outer product, compares every word with every number at once, and a sum counts them. `g̲rade`{:.language-xetal} of the negated counts puts them in order, largest first:

```xetal
w ← ᵘw̲ords ⎕N̲GET d̲isclose f̲irst ⎕ARGS
t̲ally w
l ← (w̲here 4 < '[t̲ally d̲isclose] e̲ach w) s̲elect w
u ← u̲nique l
c ← '+ r̲/ (u i̲ndexOf l) '= t̲able r̲ange t̲ally u
top ← 8 t̲ake g̲rade n̲eg c
top s̲elect u
top s̲elect c
```

Run on the README: over six thousand words. The most common long ones are the name, in lower case and as written, then literate, library, and https from its many links:

```
$ ./common.xtl README.md
6135
┌→───────────────────────────────────────────────────────────────────────────┐
│ ┌→────┐ ┌→─────┐ ┌→───────┐ ┌→──────┐ ┌→────┐ ┌→────┐ ┌→─────┐ ┌→────────┐ │
│ │xetal│ │X_eTaL│ │literate│ │library│ │https│ │every│ │github│ │decorated│ │
│ └─────┘ └──────┘ └────────┘ └───────┘ └─────┘ └─────┘ └──────┘ └─────────┘ │
└∊───────────────────────────────────────────────────────────────────────────┘
52 43 40 32 31 31 22 21
```

The counts are for that version of the README, and change as it does. The doc test in the comment of `ᵘw̲ords`{:.language-xetal}, `t̲ally ᵘw̲ords "arrays, of arrays!"`{:.language-xetal} giving 3, still passes.

Why the outer product? Counting one word at a time with `e̲ach`{:.language-xetal}, `'{ k → '+ r̲/ k = u i̲ndexOf l } e̲ach r̲ange t̲ally u`{:.language-xetal}, gives the same counts but took 12.6 seconds on my Mac. The table does all of it at once, in 0.26 seconds. That is one measurement, a comparison and not a benchmark, but the difference is plain.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

Boxes hold arrays inside arrays: `e̲nclose`{:.language-xetal} makes one and `d̲isclose`{:.language-xetal} opens one. `e̲ach`{:.language-xetal} works on every item, `m̲ap`{:.language-xetal} when the results differ in length, `m̲ix`{:.language-xetal} and `e̲nlist`{:.language-xetal} make it flat again, and `p̲artition`{:.language-xetal} cuts a text into words. On a real file, lines become boxes of word boxes, and an outer product counts every word at once.

The exercise before the next episode: add the shortest word to words.xtl, and the words sorted by length.

Next time: errors, assertions, and Never. A function that stops on a bad value, after giving 42 for a good one:

```xetal
ᵘa̲ge ← { a → a < 0 ? ⎕P̲ANIC "an age is never negative"◆ a }
ᵘa̲ge 42
ᵘa̲ge -1
```

```
42
error[panic]: an age is never negative
```

And a trap that catches a missing file and carries on with a value of its own:

```xetal
'{ @ → ⎕N̲GET "no/such/file" } ⎕T̲RAP '{ e → ⎕R̲ECOVER "no file, so nothing" }
```

```
no file, so nothing
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- **A box holds a whole array.** Texts of different lengths, lists of numbers, anything: one box is one item of the outer list.
- **Open one, or open each.** `d̲isclose`{:.language-xetal} opens one box (and says so when given many); `e̲ach`{:.language-xetal} with a train opens and works on every one.
- **Ragged is fine.** When results differ in length, `m̲ap`{:.language-xetal} keeps each in its own box; `m̲ix`{:.language-xetal} pads them into a matrix, `e̲nlist`{:.language-xetal} runs them together.
- **A mask cuts.** `p̲artition`{:.language-xetal} turns a text into words with no loop: mark the letters, and each run is a word.
- **A program from the pieces.** words.xtl is the steps put together: three functions, a doc test, and types worked out.
- **All at once beats one at a time.** Counting the words of a README with `t̲able`{:.language-xetal}, an outer product, gives the same counts as `e̲ach`{:.language-xetal}, about fifty times faster.

The X_eTaL it shows:

| Feature | In this episode |
|---------|-----------------|
| Boxes | a list of texts of different lengths is a list of boxes; the frames mark lists (→), boxes (∊) and numbers (~) |
| Counting and picking | `t̲ally`{:.language-xetal}; `s̲elect`{:.language-xetal}, counting from 1 |
| Opening and making | `d̲isclose`{:.language-xetal}, `e̲nclose`{:.language-xetal}, `c̲at`{:.language-xetal} |
| Errors | `error[rank]`: `d̲isclose`{:.language-xetal} opens one box |
| Each | `'[t̲ally d̲isclose] e̲ach w`{:.language-xetal}, a train on every item |
| Map | `'r̲ange m̲ap 1 2 3`{:.language-xetal}, results of different lengths, each boxed |
| Flat again | `m̲ix`{:.language-xetal} (padded with spaces, or 0 for numbers), `e̲nlist`{:.language-xetal} |
| Higher rank | a matrix of boxes; `m̲ix`{:.language-xetal} makes it rank 3; `s̲hape`{:.language-xetal} |
| Nested boxes | `m̲ap`{:.language-xetal} of a function that boxes: lines of words, two deep |
| Cutting | `p̲artition`{:.language-xetal} with a mask, made with `≠` or `m̲ember?`{:.language-xetal} |
| Finding | `w̲here`{:.language-xetal}, `'m̲ax r̲/`{:.language-xetal}, `f̲irst`{:.language-xetal}; `u̲nique`{:.language-xetal}, `i̲ndexOf`{:.language-xetal}, `t̲able`{:.language-xetal} (an outer product), `g̲rade`{:.language-xetal}, `n̲eg`{:.language-xetal}, `t̲ake`{:.language-xetal} |
| A program | `⎕ARGS`{:.language-xetal}, `⎕N̲GET`{:.language-xetal}, `#!`, doc tests (`xetal doc --test`), `xetal type`, `xetal lint` |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The finished programs

words.xtl, the length of each word of a text and the longest:

```xetal
⍝!/usr/bin/env xetal
⍝│ words.xtl TEXT: how long each word of the text is, and the longest.

⍝│ u:w_ords t: the words of the text t, one box each.
⍝│ >> t_ally u:w_ords "arrays of arrays"
⍝│ 3
ᵘw̲ords ← { t → (t ≠ f̲irst " ") p̲artition t }

⍝│ u:l_engths t: how many letters each word of the text t has.
ᵘl̲engths ← { t → '[t̲ally d̲isclose] e̲ach ᵘw̲ords t }

⍝│ u:l_ongest t: the longest word of the text t (the first, if tied).
ᵘl̲ongest ← { t →
  n ← ᵘl̲engths t
  d̲isclose (f̲irst w̲here n = 'm̲ax r̲/ n) s̲elect ᵘw̲ords t
}

t ← d̲isclose f̲irst ⎕ARGS
ᵘl̲engths t
ᵘl̲ongest t
```

common.xtl, the most common long words of a file:

```xetal
⍝!/usr/bin/env xetal
⍝│ common.xtl FILE: the most common long words of a file.

⍝│ What a word is made of: letters, digits and the underscore.
letters ← "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"

⍝│ u:w_ords t: the words of the text t, one box each.
⍝│ >> t_ally u:w_ords "arrays, of arrays!"
⍝│ 3
ᵘw̲ords ← { t → (t m̲ember? letters) p̲artition t }

w ← ᵘw̲ords ⎕N̲GET d̲isclose f̲irst ⎕ARGS
t̲ally w
l ← (w̲here 4 < '[t̲ally d̲isclose] e̲ach w) s̲elect w
u ← u̲nique l
c ← '+ r̲/ (u i̲ndexOf l) '= t̲able r̲ange t̲ally u
top ← 8 t̲ake g̲rade n̲eg c
top s̲elect u
top s̲elect c
```

To run them, copy the as-typed files, [words.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-18-boxes/words.xtl) and [common.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-18-boxes/common.xtl), then `./words.xtl "arrays of arrays are boxes"` and `./common.xtl README.md` (any text file will do).
