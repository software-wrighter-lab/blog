---
layout: post
title: "Array Languages #39: Your First X_eTaL Program, Two Dice, Step by Step"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, dice, probability, outer-product, simulation, testing, doc-tests, plot, video, teaching]
keywords: "first X_eTaL program, two dice, dice faces as arrays, animated roll, GRID, outer product, table, every sum of two dice, ways to make 7, each vs map, type error, Plot library, bars, functionChart, simulation, ten thousand rolls, Check library, assertions, doc tests, xetal doc --test, array languages video series"
abstract: "Thirty-ninth in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL builds a first complete program, step by step. Two dice: the six faces as arrays and a roll animated; every sum of two dice by an outer product; how many ways make each total, charted as bars; ten thousand rolls simulated and charted against the exact counts; and checks, so the program tests itself. Two mistakes are made on purpose along the way, and X_eTaL catches both."
series: "Array Languages"
series_part: 39
date: 2026-12-16 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=jBNMhoGnNcQ"
video_title: "Your First X_eTaL Program: Array Languages #19"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-libraries"
    title: "X_eTaL-libraries"
---

<img src="{{ '/assets/images/posts/block-glass-dice.webp' | relative_url }}" class="post-marker no-invert" alt="Two clear glass dice, their pips cut into the glass, on a transparent background" style="width: 205px;">

The next episode of my video series on array programming writes a whole program, one step at a time: two dice. The faces of a die are an array. Every sum of two dice is an outer product. Ten thousand rolls take one line, and the program ends by checking itself. Each step is typed and run in the editor on the libraries page, in your browser, and then the finished program is checked from the command line.

<!--more-->

<!-- DRAFT (2026-12-15), Mike: "start a draft for tomorrow's video on "your first X_eTaL" program, look at -video repo
     outline (in progress)". Written from X_eTaL-video lessons/al-15-first-program (uncommitted, 2026-12-15 19:21):
     dice.xtl and steps/01-09.xtl; no lesson.json, narration or title.txt yet (saga step 027 in progress).
     Plan row 15 (YouTube episode 19): typed in the libraries page editor; also types and lints as you go, doc tests,
     xetal doc. Pushed at X_eTaL-video 8137c4e: dice.xtl, steps/, draft.xtl linked in the box; stages/ (the whole program after each step) requested 2026-12-15.
     Every block below is rendered with X_eTaL-video's bin/xetal render and run (XETAL_PATH = X_eTaL-libraries
     libs/*/src, --seed 1): the type error (step 4, m_ap), the failing check (step 8, 5 for 6), the sums table,
     the bars, the seeded counts, 4 checks passed, and the doc test (1 passed).
     Lead image: Mike, 2026-12-15: block-glass-dice.jpg, then block-glass-dice-green.jpg with the green keyed out to transparency (despilled); no-invert.
     2026-12-15 19:43 lesson.json, outline.md, draft.xtl: editor, file, doctest, types and lint scenes added; next time (Args) and
     the exercise (three dice) taken from it; xetal type and xetal lint run on dice.xtl and draft.xtl. The roll figure is
     X_eTaL's own []S_HOW output for steps 1-2 at seed 1 (an SVG animated with SMIL), unedited.
     "Every stage": made by scratchpad stages-md.sh from stages regenerated from X_eTaL-video stages/ (a46d4ee),
     each run with --seed 1; links 200. Chart = stage 7's SVG.
     TODO: the bars and chart images from the render if wanted; video set 2026-12-16 (jBNMhoGnNcQ); Mike's go. -->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Your First X_eTaL Program: Array Languages #19](https://www.youtube.com/watch?v=jBNMhoGnNcQ)<br>[![Video](https://img.youtube.com/vi/jBNMhoGnNcQ/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=jBNMhoGnNcQ) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Live pages** | [the libraries page and its editor](https://softwarewrighter.github.io/X_eTaL-libraries/), [Plot](https://softwarewrighter.github.io/X_eTaL-libraries/#Plot/example), [Check](https://softwarewrighter.github.io/X_eTaL-libraries/#Check/example) |
| **Code** | [the finished program](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/dice.xtl) (as typed; [drawn](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/dice-xtl-rendered.md)), [the stages](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-15-first-program/stages), [the steps](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-15-first-program/steps), [the draft](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/draft.xtl), [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries), [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Check It, Types and Lints](/2026/12/08/array-languages-xetal-video-check/), [X_eTaL Tools](/2026/12/04/programming-language-tools-xetal/), [X_eTaL-libraries](/2026/10/09/array-languages-xetal-libraries/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A die, as an array

The program is written on the [libraries page](https://softwarewrighter.github.io/X_eTaL-libraries/): press Edit, type plain text on the left, and the same program is drawn on the right as X_eTaL shows it. Run runs it. The random numbers change from run to run; Seed 1 makes them repeat.

A die has six faces, and each face is a 3 by 3 grid where 1 is a pip. Six of them make an array of shape 6 3 3:

```xetal
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces
```

`⎕G̲RID`{:.language-xetal} draws an array as a grid of cells, and `⎕S̲HOW`{:.language-xetal} shows it. A rank-3 array is a stack of grids, so it is drawn as frames shown in turn: the six faces, one after another. A roll is twelve tumbles of each die, the last one the throw: `r̲oll! 12 r̲eshape 6`{:.language-xetal} picks twelve faces at random, `s̲elect`{:.language-xetal} turns them into pictures, and the two dice, with a gap between them, play as frames:

```xetal
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces
```

<figure style="float: right; width: 252px; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-dice-roll.svg' | relative_url }}" class="no-invert" alt="Two dice drawn as 3 by 3 grids of square pips, side by side, tumbling through twelve random faces and repeating" style="width: 100%; border: 1px solid #94a3b8;">
<figcaption>The roll, as X_eTaL draws it: twelve frames, the last one the throw (seed 1).</figcaption>
</figure>

The dice tumble, and land. The animation is just an array, of shape 12 3 7.

The `!` says that `r̲oll!`{:.language-xetal} is not a pure function: it can give a different answer each time.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Every sum, at once

Every sum of two dice is an outer product: each face of one die added to each face of the other.

```xetal
sums ← (r̲ange 6) '+ t̲able r̲ange 6
```

```
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
```

All 36 outcomes, with no loop. The diagonal of sevens is already visible.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Counting the ways

How many of the 36 make each total, 2 to 12? For each total, compare it with every sum and add up the matches. The first try uses `m̲ap`{:.language-xetal}:

```xetal
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } m̲ap totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways
```

X_eTaL refuses to run it:

```
error[type-mismatch]: expected a number, found Box Int
   |
11 | _ := p_rint! ('{ s -> f_ormat s } m_ap totals) p:b_ars ways
   |                                                        ---- `ways` is a Box Int
10 | ways := '{ s -> '+ r_/ r_avel s = sums } m_ap totals
   |         -------------------------------------------- `ways` gets its type here
```

`m̲ap`{:.language-xetal} keeps each result in a box, which suits results of different shapes; here every result is a single number. `e̲ach`{:.language-xetal} gives the numbers themselves, and the bars appear:

```xetal
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
```

```
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
```

Six ways to make 7, one way each to make 2 and 12.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Ten thousand rolls

Exact counts are one thing; does a simulation agree? Ten thousand rolls of two dice, and the same count:

```xetal
n ← 10000
rolls ← (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
seen ← '{ s → '+ r̲/ s = rolls } e̲ach totals
```

With `--seed 1`, the counts come out `271 538 850 1128 1440 1658 1382 1117 808 569 239`; the exact expectation for 7 is 10000 × 6 ÷ 36, about 1,667. The Plot library charts the two together, exact against simulated:

```xetal
exact ← (f̲loat n) × (f̲loat ways) ÷ 36.0
ᵘp̲oints ← { y → e̲nclose 2 11 r̲eshape (f̲loat totals) c̲at y }
_ ← ("Two dice" "sum" "rolls" "exact" "simulated") ᵖf̲unctionChart! (ᵘp̲oints exact) c̲at ᵘp̲oints f̲loat seen
```

<figure class="zoomable">
<img src="{{ '/assets/images/posts/xetal-dice-chart.svg' | relative_url }}" class="no-invert" alt="A line chart titled Two dice: rolls against the sum, 2 to 12, with two lines rising to a peak at 7 and falling again, exact and simulated, nearly on top of each other" style="width: 100%; max-width: 480px;">
<figcaption>Exact against simulated, as the Plot library draws it (seed 1).</figcaption>
</figure>

`ᵘp̲oints`{:.language-xetal} is the program's own function (the `u:` prefix marks it as the user's): it pairs the totals with a row of values, the shape the chart wants.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The program checks itself

Last, the Check library turns what we believe about two dice into tests. One of them is wrong on purpose:

```xetal
"ch:" u̲se< "Check"
c1 ← "36 outcomes" ᶜʰt̲est 36 ᶜʰi̲s '+ r̲/ ways
c2 ← "six ways to make 7" ᶜʰt̲est 5 ᶜʰi̲s 6 s̲elect ways
c3 ← "symmetric" ᶜʰt̲est ways ᶜʰi̲s r̲ev ways
c4 ← "7 is the most common" ᶜʰt̲est 7 ᶜʰi̲s f̲irst (g̲rade n̲eg seen) s̲elect totals
ᶜʰr̲eport c1 ᶜʰa̲nd c2 ᶜʰa̲nd c3 ᶜʰa̲nd c4
```

```
ok: 36 outcomes
FAIL: six ways to make 7: expected 5, got 6
ok: symmetric
ok: 7 is the most common
4 checks, 1 FAILED
```

The report names the failing check and both values. With 6 in place of 5, all four pass. The last one asks the simulation: sort the counts from most to fewest, and the first total should be 7.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## As a file, checked

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/xetal-dice-xtl-rendered.webp' | relative_url }}" class="no-invert" alt="The whole of dice.xtl as X_eTaL draws it, in its colors on a dark background: the comments, the two library imports, the faces, the roll, the documented ways function, the sums, the simulation, the chart and the four checks">
<figcaption>All of dice.xtl, as X_eTaL draws it: 37 lines. Click to enlarge.</figcaption>
</figure>

The finished program is a file, `dice.xtl`, run with `xetal run dice.xtl`. The whole program is under 40 lines, comments and blank lines included, and 20 of them are code. Counting the ways is now a function of its own, and its comment carries an example that is also a test:

```xetal
⍝│ u:w_ays sums: how many of the sums make each total, 2 to 12.
⍝│ >> u:w_ays 2 7 7 12
⍝│ 1 0 0 0 0 2 0 0 0 0 1
ᵘw̲ays ← { sums → '{ s → '+ r̲/ s = sums } e̲ach 1 + r̲ange 11 }
```

`xetal doc --test dice.xtl` runs every example in the file and compares the answers: `1 passed; 0 failed`. The documentation and the test are the same lines, so they cannot drift apart.

`xetal type dice.xtl` lists the type of every definition, and none of them was written; all were worked out:

```
u:w_ays : Int -> Int
ways : Int
exact : Float
u:p_oints : Float -> Box Float
```

`xetal lint` looks for code that could be simpler. In the draft, the program as it stood after the steps, it finds one thing:

```
warning[redundant-lambda]: this lambda only passes its arguments to `f_ormat`: write `'f_ormat`
```

`'{ s → f̲ormat s }`{:.language-xetal} becomes `'f̲ormat`{:.language-xetal}, and the finished file has no findings.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

A first complete X_eTaL program: data as arrays, every case at once with an outer product, a simulation in one line, a chart from a library, and checks that make the program test itself. Built a few lines at a time and run after every step. The types caught a mistake before it ran; checks, doc tests and lints keep it right.

The whole program, as it stands after each step, is below: drawn for reading, with a link to the as-typed file for pasting and running.

Before the next episode, open the [libraries page](https://softwarewrighter.github.io/X_eTaL-libraries/) and change the program to three dice. Which sums are now the most common?

Next time: a second program, a small command-line tool, with the Args library.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Every stage, to read or to run
{: .pos-right}

<div class="resource-box gutter-table outdent-left" markdown="1">

| The finished program (dice.xtl) | Lines |
|---|---:|
| Code | 20 |
| Comments | 11 |
| Blank | 6 |
| In all | 37 |

</div>

Each stage is the whole program after that step, drawn as X_eTaL shows it, with what it prints. The drawn form is for reading; to run a stage, copy its as-typed file (the plain-text spelling, `:=` for `←`) into the editor or a file.

<details markdown="1">
<summary>Stage 1: the faces</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
```

To run it, copy the as-typed file: [stages/01.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/01.xtl).

</details>

<details markdown="1">
<summary>Stage 2: a roll</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
```

To run it, copy the as-typed file: [stages/02.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/02.xtl).

</details>

<details markdown="1">
<summary>Stage 3: every sum</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
```

To run it, copy the as-typed file: [stages/03.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/03.xtl).

</details>

<details markdown="1">
<summary>Stage 4: how many ways, with a type error (on purpose)</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } m̲ap totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways
```

Output, with `--seed 1`:

```
error[type-mismatch]: expected a number, found Box Int
  --> stages/04.xtl:18:15
   |
18 | _ := p_rint! ('{ s -> f_ormat s } m_ap totals) p:b_ars ways
   |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |               ------------------------------- this is a Box Char
   |                                                        ---- `ways` is a Box Int
   |
17 | ways := '{ s -> '+ r_/ r_avel s = sums } m_ap totals
   |         -------------------------------------------- `ways` gets its type here
   = help: `d_isclose b` opens a box to get the value inside
```

To run it, copy the as-typed file: [stages/04.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/04.xtl).

</details>

<details markdown="1">
<summary>Stage 5: fixed: the bars</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
```

To run it, copy the as-typed file: [stages/05.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/05.xtl).

</details>

<details markdown="1">
<summary>Stage 6: ten thousand rolls</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways

⍝ Ten thousand rolls, simulated.
n ← 10000
rolls ← (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
seen ← '{ s → '+ r̲/ s = rolls } e̲ach totals
seen
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
271 538 850 1128 1440 1658 1382 1117 808 569 239
```

To run it, copy the as-typed file: [stages/06.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/06.xtl).

</details>

<details markdown="1">
<summary>Stage 7: the chart</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways

⍝ Ten thousand rolls, simulated.
n ← 10000
rolls ← (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
seen ← '{ s → '+ r̲/ s = rolls } e̲ach totals
seen

⍝ Exact against simulated, as a chart.
exact ← (f̲loat n) × (f̲loat ways) ÷ 36.0
ᵘp̲oints ← { y → e̲nclose 2 11 r̲eshape (f̲loat totals) c̲at y }
_ ← ("Two dice" "sum" "rolls" "exact" "simulated") ᵖf̲unctionChart! (ᵘp̲oints exact) c̲at ᵘp̲oints f̲loat seen
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
271 538 850 1128 1440 1658 1382 1117 808 569 239
(picture 3 drawn as an SVG)
```

To run it, copy the as-typed file: [stages/07.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/07.xtl).

</details>

<details markdown="1">
<summary>Stage 8: checks, one wrong on purpose</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways

⍝ Ten thousand rolls, simulated.
n ← 10000
rolls ← (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
seen ← '{ s → '+ r̲/ s = rolls } e̲ach totals
seen

⍝ Exact against simulated, as a chart.
exact ← (f̲loat n) × (f̲loat ways) ÷ 36.0
ᵘp̲oints ← { y → e̲nclose 2 11 r̲eshape (f̲loat totals) c̲at y }
_ ← ("Two dice" "sum" "rolls" "exact" "simulated") ᵖf̲unctionChart! (ᵘp̲oints exact) c̲at ᵘp̲oints f̲loat seen

⍝ The program checks itself.
"ch:" u̲se< "Check"
c1 ← "36 outcomes" ᶜʰt̲est 36 ᶜʰi̲s '+ r̲/ ways
c3 ← "symmetric" ᶜʰt̲est ways ᶜʰi̲s r̲ev ways
c4 ← "7 is the most common" ᶜʰt̲est 7 ᶜʰi̲s f̲irst (g̲rade n̲eg seen) s̲elect totals
c2 ← "six ways to make 7" ᶜʰt̲est 5 ᶜʰi̲s 6 s̲elect ways
ᶜʰr̲eport c1 ᶜʰa̲nd c2 ᶜʰa̲nd c3 ᶜʰa̲nd c4
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
271 538 850 1128 1440 1658 1382 1117 808 569 239
(picture 3 drawn as an SVG)
ok: 36 outcomes
FAIL: six ways to make 7: expected 5, got 6
ok: symmetric
ok: 7 is the most common
4 checks, 1 FAILED
```

To run it, copy the as-typed file: [stages/08.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/08.xtl).

</details>

<details markdown="1">
<summary>Stage 9: all passed</summary>

```xetal
⍝ Two dice, step by step. The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1
_ ← ⎕S̲HOW ⎕G̲RID faces

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝ Every sum of two dice: an outer product.
sums ← (r̲ange 6) '+ t̲able r̲ange 6
sums

⍝ How many ways to make each total, 2 to 12.
"p:" u̲se< "Plot"
totals ← 1 + r̲ange 11
ways ← '{ s → '+ r̲/ r̲avel s = sums } e̲ach totals
_ ← p̲rint! ('{ s → f̲ormat s } m̲ap totals) ᵖb̲ars ways

⍝ Ten thousand rolls, simulated.
n ← 10000
rolls ← (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
seen ← '{ s → '+ r̲/ s = rolls } e̲ach totals
seen

⍝ Exact against simulated, as a chart.
exact ← (f̲loat n) × (f̲loat ways) ÷ 36.0
ᵘp̲oints ← { y → e̲nclose 2 11 r̲eshape (f̲loat totals) c̲at y }
_ ← ("Two dice" "sum" "rolls" "exact" "simulated") ᵖf̲unctionChart! (ᵘp̲oints exact) c̲at ᵘp̲oints f̲loat seen

⍝ The program checks itself.
"ch:" u̲se< "Check"
c1 ← "36 outcomes" ᶜʰt̲est 36 ᶜʰi̲s '+ r̲/ ways
c3 ← "symmetric" ᶜʰt̲est ways ᶜʰi̲s r̲ev ways
c4 ← "7 is the most common" ᶜʰt̲est 7 ᶜʰi̲s f̲irst (g̲rade n̲eg seen) s̲elect totals
c2 ← "six ways to make 7" ᶜʰt̲est 6 ᶜʰi̲s 6 s̲elect ways
ᶜʰr̲eport c1 ᶜʰa̲nd c2 ᶜʰa̲nd c3 ᶜʰa̲nd c4
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
(picture 2 drawn as an SVG)
2 3 4  5  6  7
3 4 5  6  7  8
4 5 6  7  8  9
5 6 7  8  9 10
6 7 8  9 10 11
7 8 9 10 11 12
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
271 538 850 1128 1440 1658 1382 1117 808 569 239
(picture 3 drawn as an SVG)
ok: 36 outcomes
ok: six ways to make 7
ok: symmetric
ok: 7 is the most common
4 checks, all passed
```

To run it, copy the as-typed file: [stages/09.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/stages/09.xtl).

</details>

<details markdown="1">
<summary>The finished program: dice.xtl</summary>

```xetal
⍝!/usr/bin/env xetal
⍝│ Two dice: a roll, animated; every sum, exact; ten thousand rolls,
⍝│ simulated; and checks that the two agree.
"p:" u̲se< "Plot"
"ch:" u̲se< "Check"

⍝ The six faces of a die: 1 is a pip.
faces ← 6 3 3 r̲eshape 0 0 0 0 1 0 0 0 0  1 0 0 0 0 0 0 0 1  1 0 0 0 1 0 0 0 1  1 0 1 0 0 0 1 0 1  1 0 1 0 1 0 1 0 1  1 0 1 1 0 1 1 0 1

⍝ A roll: twelve tumbles of each die, the last one the throw.
a ← r̲oll! 12 r̲eshape 6
b ← r̲oll! 12 r̲eshape 6
_ ← ⎕S̲HOW ⎕G̲RID (a s̲elect faces) c̲at₃ (12 3 1 r̲eshape 0) c̲at₃ b s̲elect faces

⍝│ u:w_ays sums: how many of the sums make each total, 2 to 12.
⍝│ >> u:w_ays 2 7 7 12
⍝│ 1 0 0 0 0 2 0 0 0 0 1
ᵘw̲ays ← { sums → '{ s → '+ r̲/ s = sums } e̲ach 1 + r̲ange 11 }

⍝ Every sum of two dice, exact: an outer product.
totals ← 1 + r̲ange 11
ways ← ᵘw̲ays r̲avel (r̲ange 6) '+ t̲able r̲ange 6
_ ← p̲rint! ('f̲ormat m̲ap totals) ᵖb̲ars ways

⍝ Ten thousand rolls, simulated, against the exact counts.
n ← 10000
seen ← ᵘw̲ays (r̲oll! n r̲eshape 6) + r̲oll! n r̲eshape 6
exact ← (f̲loat n) × (f̲loat ways) ÷ 36.0
ᵘp̲oints ← { y → e̲nclose 2 11 r̲eshape (f̲loat totals) c̲at y }
_ ← ("Two dice" "sum" "rolls" "exact" "simulated") ᵖf̲unctionChart! (ᵘp̲oints exact) c̲at ᵘp̲oints f̲loat seen

⍝ The program checks itself.
c1 ← "36 outcomes" ᶜʰt̲est 36 ᶜʰi̲s '+ r̲/ ways
c2 ← "six ways to make 7" ᶜʰt̲est 6 ᶜʰi̲s 6 s̲elect ways
c3 ← "symmetric" ᶜʰt̲est ways ᶜʰi̲s r̲ev ways
c4 ← "7 is the most common" ᶜʰt̲est 7 ᶜʰi̲s f̲irst (g̲rade n̲eg seen) s̲elect totals
ᶜʰr̲eport c1 ᶜʰa̲nd c2 ᶜʰa̲nd c3 ᶜʰa̲nd c4
```

Output, with `--seed 1`:

```
(picture 1 drawn as an SVG)
2  |####### 1
3  |############# 2
4  |#################### 3
5  |########################### 4
6  |################################# 5
7  |######################################## 6
8  |################################# 5
9  |########################### 4
10 |#################### 3
11 |############# 2
12 |####### 1
(picture 2 drawn as an SVG)
ok: 36 outcomes
ok: six ways to make 7
ok: symmetric
ok: 7 is the most common
4 checks, all passed
```

To run it, copy the as-typed file: [dice.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-15-first-program/dice.xtl).

</details>
