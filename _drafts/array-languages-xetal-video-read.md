---
layout: post
title: "Array Languages #33: Read and Understand It, Many Tools for Reading an X_eTaL Program"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, tools, pretty-print, formatter, repl, notebook, lint, macros, macro-expansion, explorer, debugger, reverse-debugging, editor, video, teaching]
keywords: "X_eTaL tools, xetal render, just pp, xetal fmt, xetal --box, xetal repl, just show, notebook, xetal type, xetal lint, Lint and Fix, xetal expand, xetal explore, expression tree, xetal debug, step back, reverse debugging, watches, xetal edit, xetal doc, xetal dap, array languages video series"
abstract: "Thirty-third in the Array Languages series: the December 10th episode of the video series that teaches array programming with X_eTaL. One seven-line program goes through many of the tools for reading it, at the command line and in the browser: pretty print, format and box to see it; a session, show and the notebook to try it; type and lint to check it; expand to see what a macro wrote; explore for the value of every part of an expression; a debugger that steps back; and an editor that draws each line as you type it."
series: "Array Languages"
series_part: 33
date: 2026-12-10 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=NRn5s3FZ0VA"
video_title: "Read and Understand It: Every Tool for Reading a Program: Array Languages #13"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-10), for the episode 13 video (lessons/al-13-read in X_eTaL-video, rendered 2026-12-10 19:00; title.txt
     "Read and Understand It: Every Tool for Reading a Program: Array Languages #13"). Video NRn5s3FZ0VA (Mike, 2026-12-10; unlisted, public soon). Every listing below was run at the video repo's pin dec771ee (bin/xetal): run, render,
     fmt, --box, repl, type, lint, expand. The explore tree and the show notebook are the video's slides (interactive tools). No
     episode numbers in the text (Mike). "Many tools", not "every tool" (Mike): LSP, IDE plug-ins, editor modes are not covered. Lead image: Mike's block-brazil-term-white.jpg (Dropbox, 2026-12-10), green keyed out. -->

<img src="{{ '/assets/images/posts/block-brazil-terminal.webp' | relative_url }}" class="post-marker no-invert" alt="An old teleprinter rebuilt as a terminal: a typewriter keyboard and its mechanism under two small screens reading OK and X_eTaL, with a framed magnifying glass in front of one" style="width: 205px;">

The December 10th episode of my video series on array programming is about reading a program you didn't write, or wrote a while ago. X_eTaL has tools for the questions you might ask of it: how is this grouped, what shape is that, which line printed this, what did the macro write, what was the value of this part, and how did it get here? This episode takes one small program through many of them, at the command line and in the browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Read and Understand It: Every Tool for Reading a Program: Array Languages #13](https://www.youtube.com/watch?v=NRn5s3FZ0VA)<br>[![Video](https://img.youtube.com/vi/NRn5s3FZ0VA/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=NRn5s3FZ0VA) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video) |
| **Related posts** | [Eager by Default, Lazy on Request](/2026/12/09/array-languages-xetal-eager-lazy-anaphora/), [Check It, Types and Lints](/2026/12/08/array-languages-xetal-video-check/), [X_eTaL's Tools, Built, Planned and Wanted](/2026/10/27/array-languages-xetal-tooling/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## One small program

Two students' scores on three quizzes, a function for the mean, which scores are high and how many on each quiz, a macro call, and a call of the mean:

```xetal
"x:" u̲se< "Macros"
scores ← 2 3 r̲eshape 80 92 75 60 88 90
ᵘm̲ean ← { ('+ r̲/ ⍵) ÷ t̲ally ⍵ }
high ← scores > 85
'+ r̲/₁ high
c"3 + 4" ˣw̲ith< c"it × it"
ᵘm̲ean 2 4 9 1
```

`xetal run` prints three results:

```
0 2 1
49
4.0
```

But not which line printed each one, or why. The tools below answer that.

## See it

`xetal render` (or `just pp FILE` in the X_eTaL repository) draws a file decorated and in color, as the listing above is: functions, numbers and strings each have a color, and an error is shown in red.

`xetal fmt` writes every bracket out, so you can see what each function takes. The mean is the sum, divided by the tally:

```xetal
ᵘm̲ean ← { (('+ r̲/ ⍵) ÷ (t̲ally ⍵)) }
```

`--box` draws an array in a frame, as APL2's DISPLAY did. Two rows and three columns; an arrow marks each axis, so you see the shape, not only the numbers:

```
┌→───────┐
↓80 92 75│
│60 88 90│
└~───────┘
```

## Try it

`xetal repl` (`just repl`) is a session: type a line and see its result. Names stay, so each line can build on the last, and a mistake loses only that line:

```xetal
x ← 3
x × 1 2 3            ⍝ 3 6 9
y + 1                ⍝ error[undefined-name]: y is not defined
x × x                ⍝ 9
```

`just show FILE` runs a whole file as a notebook: each line drawn, with what it printed under it. Now you know which line printed what:

```
'+ r̲/₁ high
0 2 1

c"3 + 4" ˣw̲ith< c"it × it"
49

ᵘm̲ean 2 4 9 1
4.0
```

In the browser, the [live demo](https://softwarewrighter.github.io/X_eTaL/) has the same thing: Notebook runs the whole program, Step runs one line at a time, and Boxed draws every array in its frame.

## Check it

`xetal type` says what each name is; the mean takes whole numbers and gives a decimal. `xetal lint` looks for mistakes and finds none here.

```
scores : Int
u:m_ean : Int -> Float
high : Bool
```

[Check It, Types and Lints](/2026/12/08/array-languages-xetal-video-check/) covers both. The browser has a Lint button; when it can fix what it found, the button becomes Fix, and pressing it changes the code. Given `{ n̲eg ⍵ } e̲ach 1 2 3`, lint finds a lambda that only passes its argument along:

```
warning[redundant-lambda]: this lambda only passes its arguments to `n_eg`: write `'n_eg`
```

## Expand: what a macro wrote

A macro writes code for you, and `xetal expand` shows what it wrote. Here `ˣw̲ith<` names the value of `3 + 4` `it`, then squares it:

```xetal
{ @ → it ← (3 + 4)◆ it × it } @
```

The browser's Debug page shows the same expansion, in its Expanded tab.

## Explore: every part

`xetal explore` runs an expression and keeps the value of every part. Put the cursor on a part and it shows its type and value; Ctrl-T draws the parts as a tree, each with the value it had:

```
ᵘm̲ean ←         <function>      Int -> Float
└─ {            <function>      Int -> Float
   └─ ÷
      ├─ '+ r̲/
      │  └─ ⍵   Int 4: 2 4 9 1  Int
      └─ t̲ally  4               Int
         └─ ⍵   Int 4: 2 4 9 1  Int
ᵘm̲ean           4.0             Float
└─ 2 4 9 1      Int 4: 2 4 9 1  Int
```

The browser's Explore does the same: point at the tally and it is 4; point at the last line and the mean is 4.0; Tree draws the parts.

## Debug: step, and step back

`xetal debug` runs a program one step at a time in the terminal: F10 steps over a line, F11 steps into a call, and Shift-F5 steps back to the line before. F9 sets a breakpoint, and watches follow an expression as you go.

In the browser it is the Debug page: step over, and each variable appears as it is made; type a watch, such as `scores > 85`, and it follows along; step back, and `high` isn't made yet. `xetal dap` serves the same debugger to your own editor (VS Code, Emacs, Neovim).

## Edit: as you write it

`xetal edit` (`just edit FILE`) shows your text on the left, drawn on the right, and the types below, updated as you type; Ctrl-R runs it. The browser's Terminal page is the same editor.

## Which tool, when

| To see | Use |
|---|---|
| the grouping | `xetal fmt` |
| the shape | `--box` |
| each line's result | `just show`, Notebook |
| what a macro wrote | `xetal expand`, Expanded |
| one part's value | `xetal explore`, Explore |
| each step, and back | `xetal debug`, Debug |

There is more: `xetal doc` documents a program and runs its examples, which a future episode uses. And these are not all the tools: the X_eTaL repository has an Emacs mode and a VS Code extension, and a language server (LSP), so any editor can show types, lints and fixes as you type, is planned. More are possible.

## In short, and next time

I would rather ask the program than remember what it does. Each of these tools answers one question about the code, and together they make a new and concise language easier to read than it looks. More tools are planned.

Next time: machine learning, with X_eTaL. Future episodes cover demos and games, math, flow-based programming and microservices, and graphics.

Before the next episode, the exercise: open the [browser editor](https://softwarewrighter.github.io/X_eTaL/), pick a demo, and explore one line until you know the value of every part.
