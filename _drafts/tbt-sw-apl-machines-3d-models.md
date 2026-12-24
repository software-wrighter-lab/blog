---
layout: post
title: "TBT #16: APL Timeline"
categories: [tbt, programming-history, retrocomputing, languages]
tags: [throwback-thursday, apl, sw-apl, ibm-2741, ibm-029, ibm-5100, trs-80, ibm-pc, ibm-3279, console-3d, 3d-models, gltf, three-js, sculta, timeline]
keywords: "sw-apl, APL timeline, APL in the browser, IBM 2741, IBM 029 keypunch, IBM 5100, TRS-80 Model I, IBM PC, IBM 3279, console-3D, 3D models, glTF, baked ambient occlusion, try-3D-modelling-engines, Sculta, X_eTaL"
abstract: "Every live demo on my APL timeline now opens in 3D, on more accurate models of its machine from console-3D: the 2741 prints on real continuous form from column 1, the 029's card moves a column per punch, and the 5100, TRS-80, PC and 3279 put each session on a measured screen. The models are built as programs, and try-3D-modelling-engines builds the same kind of models with one engine after another. The video walks the timeline, typing the same few lines on each machine, and then in my own array languages."
series: "Throwback Thursday"
series_part: 16
video_url: "https://www.youtube.com/watch?v=R723VnKqBRQ"
video_title: "A Timeline of APL, Live: from APL\\360 to X_eTaL"
date: 2026-12-24 00:15:00 -0800
repo_urls:
  - url: "https://github.com/sw-vibe-coding/sw-apl"
    title: "sw-apl"
  - url: "https://github.com/softwarewrighter/console-3D"
    title: "console-3D"
  - url: "https://github.com/softwarewrighter/try-3D-modelling-engines"
    title: "try-3D-modelling-engines"
---

<!-- DRAFT (2026-12-23, for Thursday 12/24). Mike: "start a tbt draft for tomorrow, subject sw-vibe-coding/sw-apl repo's recent
     updates to more accurate models for the interactive 3D demos, -video repo agent is working on outline"; "mention console-3D
     repo and try-3D-modelling-engines repo". Sources: sw-apl at 198db2d (step 074 machines-refresh, parts 1-5, 2026-12-23:
     986b876, 378df1c, 9e5e3ca, 3cb687a, 2b36c8e; steps 058-066, 2026-12-14/15: 2741 baked and lit, baked-AO machines, B/C/D in 3D,
     U and E open in 3D; plan a0f9b6d: U's printer with or without the APL print bar, still to come); console-3D at 95a43fd; the
     try-3D-modelling-engines README. All six demo URLs return 200. Lead image: Mike's block-apl-fruit.jpg (2026-12-23), slate background keyed out, 600px, no-invert.
     Video: the outline is in progress in the video repo; add video_url, video_title and the Video row when it is up, and recheck
     the post against the outline. Intro and closing in Mike's words (2026-12-23/24). The video section: lines from the outline, rerun in sw-apl (target/release, modes 70 75 80 83 74) and sw-apl2, and X_eTaL with the pinned bin/xetal; cor24-apl and sw-MLPL described, not run; Mike's dates as the outline gives them. No bob links (Mike, 2026-12-23, for older
     posts; kept out here too until he says). -->

<img src="{{ '/assets/images/posts/block-apl-fruit.webp' | relative_url }}" class="post-marker no-invert" alt="The letters APL made of fruit: lemons, oranges, watermelon slices, apples, figs, grapes, kiwis, pears, bananas, a pomegranate and blueberries" style="width: 300px;">

I have been working on improving my 3D models of consoles, and I just updated my [APL timeline](https://sw-apl.softwarewrighter.com/) to use the latest ones. Last time in this series, its 1970 stop, <u>A</u>'70, had just begun printing on an [IBM 2741 in 3D](/2026/11/19/tbt-apl-2741-green-bar/); since then every live demo on the timeline has opened in 3D, on its own machine.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [A Timeline of APL, Live: from APL\360 to X_eTaL](https://www.youtube.com/watch?v=R723VnKqBRQ)<br>[![Video](https://img.youtube.com/vi/R723VnKqBRQ/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=R723VnKqBRQ) |
| **Timeline** | [APL timeline](https://sw-apl.softwarewrighter.com/) |
| **Live demos** | [<u>A</u>'70](https://sw-apl.softwarewrighter.com/demo.html?mode=A), [<u>U</u>'74](https://sw-apl.softwarewrighter.com/demo.html?mode=U), [<u>B</u>'75](https://sw-apl.softwarewrighter.com/demo.html?mode=B), [<u>C</u>'80](https://sw-apl.softwarewrighter.com/demo.html?mode=C), [<u>D</u>'83](https://sw-apl.softwarewrighter.com/demo.html?mode=D), [<u>E</u>'95](https://sw-apl.softwarewrighter.com/demo.html?mode=E) |
| **Models** | [console-3D live](https://softwarewrighter.github.io/console-3D/live/), [try-3D-modelling-engines](https://softwarewrighter.github.io/try-3D-modelling-engines/) |
| **Code** | [sw-apl](https://github.com/sw-vibe-coding/sw-apl), [console-3D](https://github.com/softwarewrighter/console-3D), [try-3D-modelling-engines](https://github.com/softwarewrighter/try-3D-modelling-engines), [the lesson](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/apl-timeline) |
| **Prior post** | [TBT #15: APL\360 on an IBM 2741, Printing on Green-Bar Paper](/2026/11/19/tbt-apl-2741-green-bar/) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Six machines, six demos

Each mode of sw-apl is modeled on an APL that shipped, and each demo runs on the machine people used it on:

| Demo | APL | Machine |
|---|---|---|
| <u>A</u>'70 | APL\360 | IBM 2741 terminal, printing on paper |
| <u>U</u>'74 | University of Maryland APL, a batch job on a UNIVAC 1110 | IBM 029 keypunch, which has no APL characters |
| <u>B</u>'75 | the APL of the IBM 5100 family | IBM 5100, its small screen |
| <u>C</u>'80 | APL80 | TRS-80 Model I |
| <u>D</u>'83 | IBM Personal Computer APL | IBM PC with both the monochrome and the color display |
| <u>E</u>'95 | APL2 under VM/CMS | IBM 3279 color display |

By mid-December all six opened in 3D, with the session on the machine's own screen or paper, and lit with baked ambient occlusion (shadows worked out once, when the model is made, and stored with it). This week's change is the models themselves.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The video: a walk along the timeline

The video opens the [timeline](https://sw-apl.softwarewrighter.com/) at 1970, with the earlier history to the left and the later years, and my own APLs, to the right. Then it opens each live demo in turn, shows its machine in the Full, Half and Closeup views, and types a few lines in Closeup. Here are the lines, run again in sw-apl's modes for this post:

**<u>A</u>'70: APL\360 on the 2741.** I learned APL on a 2741 in 1972.

```
      ⍳5
1 2 3 4 5
      +/⍳10
55
      2 3⍴⍳6
1 2 3
4 5 6
```

**<u>U</u>'74: University of Maryland APL, punched on the 029.** It ran on a UNIVAC 1110, from decks of cards; I punched decks at SUNY Albany in 1976 and 1977. The 029 has no APL characters, so each glyph is a dollar sign and two letters: `$IO` is iota and `$RH` is rho. The listing shows each card, then the line as APL reads it:

```
0001  $IO 5
      ⍳ 5
1 2 3 4 5
0002  +/$IO 10
      +/⍳ 10
55
0003  3 3$RH$IO 9
      3 3⍴⍳ 9
1 2 3
4 5 6
7 8 9
```

**<u>B</u>'75: the IBM 5100.** APL from APLSV, on a desk; IBM announced it in September 1975.

```
      +\⍳5
1 3 6 10 15
      ×/⍳5
120
      ○1
3.1416
```

**<u>C</u>'80: APL80 on the TRS-80 Model I.** Typed in APL80's own characters on a green 64 by 16 screen, a shifted letter for each glyph: `i` for iota, `p` for rho. I used APL80 in 1980.

```
      i5
1 2 3 4 5
      +/i10
55
      3 3pi9
1 2 3
4 5 6
7 8 9
```

**<u>D</u>'83: IBM PC APL.** From the IBM Madrid Scientific Center; it required the 8087 math coprocessor.

```
      ×/⍳5
120
      2 2⍴⍳4
1 2
3 4
```

**<u>E</u>'95: APL2 on the 3279.** APL2 Version 2 under VM/CMS, on a color graphics terminal, with graphs drawn on the same screen; I used it in the mid-1990s. Nested arrays are the step past flat ones: an item of an array can be an array. The video also draws a sine wave through AP 126.

```
      (1 2 3) (4 5) 6 (7 8 9 10)
 1 2 3  4 5  6  7 8 9 10
      ⊃'ONE' 'TWO' 'THREE'
ONE
TWO
THREE
```

Then my own array languages, each on its own live page:

- [sw-cor24-apl](https://sw-embed.github.io/web-sw-cor24-apl/), my APL for the COR24-TB development board, written in C: an integer-only subset of APL, with names in place of glyphs.
- [sw-MLPL](https://mlpl.softwarewrighter.com/), my first custom array language, in Rust, for machine learning and general-purpose applications.
- [X_eTaL](https://softwarewrighter.github.io/X_eTaL/), my newest, the eXperimental Extensible Typed Array Language, in Rust, for math on CPUs, GPUs and FPGAs. The same three lines as <u>A</u>'70, in its words:

```xetal
r̲ange 5                 ⍝ 1 2 3 4 5
'+ r̲/ r̲ange 10          ⍝ 55
2 3 r̲eshape r̲ange 6     ⍝ 1 2 3 / 4 5 6
```

From a typewriter terminal to an FPGA, the same few lines in each.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The models come from console-3D

[console-3D](https://github.com/softwarewrighter/console-3D) is where the machines are built. Each one is a program, not a hand-made mesh: X_eTaL's Blender extension and a set of construction helpers build it from measurements and reference photos, then export it to glTF (and Blender, OBJ and test renders). Its [live page](https://softwarewrighter.github.io/console-3D/live/) shows all nine: the IBM 2741, 1053, 5471, 3279 and 029, the dual-monitor IBM PC, the TRS-80 Model I, the COR24-TB board and a MacBook Pro.

sw-apl copies console-3D's published models byte for byte, so when a model improves there, the demo picks it up. The timeline's thumbnails are console-3D's renders too.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What changed, machine by machine

| Machine | What's more accurate now |
|---|---|
| 2741 | Real 14 7/8 inch continuous form wrapped on the platen, and the model says where its print area is, so column 1 prints just right of the pin holes and the newest line sits on the strike line. One of the paper bail's rollers sat over columns 6 to 11 and hid the start of each line; the page slides it along its rod, as an operator would. |
| 029 | IBM's size for the keypunch, and the card now sits in the punch station. As you punch, the card moves one column to the left while the punch stays still, so the punched columns pile up to its left, as on the machine. The holes fall on a real card's grid: columns 0.087 inch apart on a 7.375 inch card. |
| 5100 | The screen's glass is 35 mm further forward than before, and the views (Closeup, Half, Full) are aimed at its measured center. |
| TRS-80 | The screen's position is measured, and the views moved to it; Half is drawn back so the monitor's top shows. |
| PC | Both monitors moved in the new model, and the views follow them. |
| 3279 | The glass is now 332 by 246 mm, so the screen's texture is 1280 by 948, with its 80 by 32 character cells resized to fit. |

Still to come for <u>U</u>'74: a choice of printer, with or without the APL print bar, so a listing can come back with the glyphs or without them.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Where the models are going

[try-3D-modelling-engines](https://github.com/softwarewrighter/try-3D-modelling-engines) is the experiment beside console-3D: headless 3D modeling engines driven by text, for AI agents. The same models, mostly written as [X_eTaL](https://github.com/softwarewrighter/X_eTaL) programs, are built by one engine after another and compared. The repo's name has followed the engines: it was try-forma, then try-sculta, after [Sculta](https://github.com/wrong-nebula/sculta), a small 3D modeling engine written in Rust. Its [live pages](https://softwarewrighter.github.io/try-3D-modelling-engines/) show the models, the [X_eTaL programs](https://softwarewrighter.github.io/try-3D-modelling-engines/xetal.html) behind them, and an [animation](https://softwarewrighter.github.io/try-3D-modelling-engines/anim.html) whose poses X_eTaL works out in the page.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Try it

Open the [timeline](https://sw-apl.softwarewrighter.com/) and pick a machine, or go straight to one: [<u>A</u>'70](https://sw-apl.softwarewrighter.com/demo.html?mode=A) to watch the 2741 print from column 1, or [<u>U</u>'74](https://sw-apl.softwarewrighter.com/demo.html?mode=U) to see the 029's card move as you punch.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

This is ongoing work toward building my virtual computer history museum. Still to come: APL on the IBM 1130.
