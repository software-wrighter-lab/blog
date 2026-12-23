---
layout: post
title: "Array Languages #35: What Else Can You Do with X_eTaL? Demos, Games and Extensions"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, demos, games, game-of-life, mandelbrot, extensions, graphics, three-js, audio, 3d-modeling, algorithms, data-structures, video, teaching]
keywords: "X_eTaL demos, X_eTaL-demos, Game of Life, life microscope, torus, Mandelbrot, reaction-diffusion, n-body, Fourier epicycles, sandpile, Unix tools in X_eTaL, X_eTaL-games, 2048, Minesweeper, raycaster, tower defense, X_eTaL-extensions, music visualizer, neon city, assembly cell, try-3D-modelling-engines, Sculta, Forma, X_eTaL-algorithms, sorting traced, X_eTaL-data-structures, persistent data structures, array languages video series"
abstract: "Thirty-fifth in the Array Languages series: the December 12th episode of the video series that teaches array programming with X_eTaL shows what else the language does besides machine learning: demonstrations (Life in one line, on a board that wraps like a donut; the Mandelbrot set; gravity; a sandpile; the Unix tools), games built around one array idea each, extensions in Rust (a music visualizer, a neon city, a robot assembly cell), 3D models computed for Sculta, and algorithms and data structures, written out and traced."
series: "Array Languages"
series_part: 35
date: 2026-12-12 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=cWPbl2BHC1c"
video_title: "What Else You Can Do with X_eTaL: Array Languages #15"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-demos"
    title: "X_eTaL-demos"
  - url: "https://github.com/softwarewrighter/X_eTaL-games"
    title: "X_eTaL-games"
  - url: "https://github.com/softwarewrighter/X_eTaL-extensions"
    title: "X_eTaL-extensions"
  - url: "https://github.com/softwarewrighter/try-3D-modelling-engines"
    title: "try-3D-modelling-engines"
  - url: "https://github.com/softwarewrighter/X_eTaL-algorithms"
    title: "X_eTaL-algorithms"
  - url: "https://github.com/softwarewrighter/X_eTaL-data-structures"
    title: "X_eTaL-data-structures"
  - url: "https://github.com/softwarewrighter/X_eTaL-libraries"
    title: "X_eTaL-libraries"
---

<img src="{{ '/assets/images/posts/block-demo.webp' | relative_url }}" class="post-marker no-invert" alt="A workshop at night in blue and teal: a framed poster of a robot built from gauges and gears hangs over desks of monitors, tools, shelves of parts and a circuit board" style="width: 205px;">

The December 12th episode of my video series on array programming shows what else you can do with X_eTaL, besides machine learning: demonstrations, games, extensions, 3D models, and algorithms and data structures. Every page runs in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [What Else You Can Do with X_eTaL: Array Languages #15](https://www.youtube.com/watch?v=cWPbl2BHC1c)<br>[![Video](https://img.youtube.com/vi/cWPbl2BHC1c/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=cWPbl2BHC1c) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Live pages** | [demos](https://softwarewrighter.github.io/X_eTaL-demos/), [games](https://softwarewrighter.github.io/X_eTaL-games/), [extensions](https://softwarewrighter.github.io/X_eTaL-extensions/), [try-3D-modelling-engines](https://softwarewrighter.github.io/try-3D-modelling-engines/), [algorithms](https://softwarewrighter.github.io/X_eTaL-algorithms/), [data structures](https://softwarewrighter.github.io/X_eTaL-data-structures/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos), [X_eTaL-games](https://github.com/softwarewrighter/X_eTaL-games), [X_eTaL-extensions](https://github.com/softwarewrighter/X_eTaL-extensions), [try-3D-modelling-engines](https://github.com/softwarewrighter/try-3D-modelling-engines), [X_eTaL-algorithms](https://github.com/softwarewrighter/X_eTaL-algorithms), [X_eTaL-data-structures](https://github.com/softwarewrighter/X_eTaL-data-structures), [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries) |
| **Related posts** | [Why X_eTaL, to Study Machine Learning](/2026/12/11/array-languages-xetal-video-ml/), [X_eTaL-extensions, Extending the Machine](/2026/10/10/array-languages-xetal-extensions/), [X_eTaL-games, Rules That Are Arrays](/2026/10/12/array-languages-xetal-games/), [X_eTaL and Blender](/2026/10/15/array-languages-xetal-blender/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Demonstrations

[X_eTaL-demos](https://softwarewrighter.github.io/X_eTaL-demos/) are small programs that make something worth watching, and each page shows the program that ran.

- **[Life, in one line](https://softwarewrighter.github.io/X_eTaL-demos/life-microscope/).** John Conway's Game of Life is one line of X_eTaL: the board is shifted nine ways, the nine copies are added up and compared, and that gives the next board. Pick a stage to see every array the line builds. The shifts wrap around: off the right edge you come back on the left, off the top you come back at the bottom. So the board is really the surface of a donut.
- **[The Mandelbrot set](https://softwarewrighter.github.io/X_eTaL-demos/mandelbrot/).** Every point of the picture is worked out at once, as one array. Click, and it zooms in along the edge of the set.
- **[Patterns that grow](https://softwarewrighter.github.io/X_eTaL-demos/reaction-diffusion/).** Two chemicals on a grid, spreading and reacting; a few array expressions a step, and mazes grow by themselves.
- **[Gravity](https://softwarewrighter.github.io/X_eTaL-demos/nbody/).** Three equal masses chase each other round a figure eight, with the pull of every pair worked out at once.
- **[Circles on circles](https://softwarewrighter.github.io/X_eTaL-demos/fourier-epicycles/).** Each turns at its own speed, chained end to end, and the tip of the last draws a star. With two circles it is a rough loop; add more, and it gets closer to the star.
- **[A sandpile](https://softwarewrighter.github.io/X_eTaL-demos/sandpile/).** Drop ten thousand grains in the middle. Every cell topples at once, until a pattern settles.

Not everything is a picture. Small versions of the Unix tools `cat`, `grep`, `sort` and `head` are written in X_eTaL. They have only a few options, but on the sample their output matches the real tools:

```
xetalcat sample.txt | xetalgrep the | xetalsort | xetalhead -n 3
jumps over the lazy dog
the lazy dog sleeps
the quick brown fox
```

This is the heart of `sort`:

```xetal
rank ← g̲rade g̲rade ᵖm̲atrix t
n ← ᵖo̲ut (g̲rade (ᵖl̲ines t) s̲elect rank) s̲elect t
```

## Games

Each of the [X_eTaL-games](https://softwarewrighter.github.io/X_eTaL-games/) is written around one array idea. The rules are in X_eTaL, and the page shows only what X_eTaL prints.

- **[2048](https://softwarewrighter.github.io/X_eTaL-games/2048/).** A move left slides and merges every row at once; the other moves turn the board first, with reverse and transpose.
- **[Minesweeper](https://softwarewrighter.github.io/X_eTaL-games/minesweeper/).** It counts the mines around each square the way Life counts neighbors: the board is shifted every way and added up.
- **[A view in 3D](https://softwarewrighter.github.io/X_eTaL-games/raycaster/).** A raycaster draws a maze in 3D, with one ray for every column of the picture, all stepping through the maze together until each hits a wall.
- **[Tower defense](https://softwarewrighter.github.io/X_eTaL-games/tower-defense/).** Every tower is checked against every creep, in one table. Each thing in the game is a row, and each system works on whole columns at once; the [racer](https://softwarewrighter.github.io/X_eTaL-games/racer/) and [Asteroids](https://softwarewrighter.github.io/X_eTaL-games/asteroids/) are made the same way.

## Extensions

Some things need more than X_eTaL: a window, sound, a database or the web. [X_eTaL-extensions](https://softwarewrighter.github.io/X_eTaL-extensions/) add them. They are written in Rust, and X_eTaL calls them like any other function.

- **A music visualizer.** Rust decodes and plays the music. X_eTaL works out the spectrum, with one product against tables of cosines and sines, then turns it into sixteen spokes: bass in blue, the middle in green, high notes in orange.
- **[The neon city](https://softwarewrighter.github.io/X_eTaL-extensions/three/live/).** Built by X_eTaL from a seed, running in your browser, and drawn by a 3D player. Ride through it, fly or walk; press another, and a new city is built.
- **[A robot assembly cell](https://softwarewrighter.github.io/X_eTaL-extensions/cell/live/), simulated.** Arms, tools and a microscope build a small circuit in free air, one command at a time; this program builds a blinking light.

## 3D models, computed

[Sculta](https://github.com/wrong-nebula/sculta) (originally named Forma) is a small 3D modeling engine, written in Rust. In [try-3D-modelling-engines](https://softwarewrighter.github.io/try-3D-modelling-engines/xetal.html), X_eTaL works out the shapes as arrays and writes the model for Sculta to build: a castle, a matrix product, a dome, a robot arm, gears, and a goblin.

## Algorithms and data structures

[Sorting, written out](https://softwarewrighter.github.io/X_eTaL-algorithms/sorting/): bubble sort, selection sort and six more, each traced state by state, with its comparisons and swaps counted. Type your own numbers, and move the step. It is part of [X_eTaL-algorithms](https://softwarewrighter.github.io/X_eTaL-algorithms/).

And [data structures](https://softwarewrighter.github.io/X_eTaL-data-structures/): stacks, queues, heaps, union-find and graphs. In X_eTaL values never change, so every structure is persistent: after a change, the old one is still there.

| Repository | What it holds |
|---|---|
| [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos) | programs worth watching |
| [X_eTaL-games](https://github.com/softwarewrighter/X_eTaL-games) | games, one array idea each |
| [X_eTaL-extensions](https://github.com/softwarewrighter/X_eTaL-extensions) | native code: sound, 3D, data, the web |
| [try-3D-modelling-engines](https://github.com/softwarewrighter/try-3D-modelling-engines) | 3D models, computed |
| [X_eTaL-algorithms](https://github.com/softwarewrighter/X_eTaL-algorithms) | algorithms, written out and traced |
| [X_eTaL-data-structures](https://github.com/softwarewrighter/X_eTaL-data-structures) | persistent data structures |
| [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries) | reusable libraries and macros |

## In short, and next time

X_eTaL is not only for machine learning. Pictures, games, sound, 3D and algorithms, all as arrays, and all of it you can run.

Next time: math. A polynomial written the way you write it in math, an equation written as a paper prints it, matrices with solve, inverse and determinant, shapes with areas and convex hulls, and graphs with shortest paths. Future episodes cover flow-based programming, microservices and graphics.

Before the next episode, the exercise: open the [Life page](https://softwarewrighter.github.io/X_eTaL-demos/life-microscope/), put a glider near an edge, and watch it go off one side and come back on the other.

---

<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/12/15: Forma, the 3D modeling engine, was renamed Sculta, and try-forma became try-sculta (<a href="https://github.com/softwarewrighter/try-sculta/commit/fd9efc5">fd9efc5</a>); names and links updated, since the old try-forma pages no longer load. <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-12-12-array-languages-xetal-video-demos.md">Post history</a>.]</em></p>

<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/12/23: try-sculta was renamed try-3D-modelling-engines (<a href="https://github.com/softwarewrighter/try-3D-modelling-engines/commit/7f944ba">7f944ba</a>); its name and links updated, since the old try-sculta pages no longer load. <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-12-12-array-languages-xetal-video-demos.md">Post history</a>.]</em></p>
