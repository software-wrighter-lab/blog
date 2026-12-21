---
layout: post
title: "Saw #24: Saving the Mac's SSD, Spotting the Differences, Chords on a Donut, and an APL in Forthlet"
categories: [tools]
tags: [sharpen-the-saw, ssd, disk-wear, smart, smartctl, nvme, ai-coding-agents, macos, apple-silicon, arch-linux, rust, cli, agentrail, console-3d, 3d-models, blender, reference-photos, spot-the-differences, music-pipe-rs, tonnetz, torus, chords, music-theory, x-etal, forthlet, apl, apl-repl, glyph-macro, tuplet]
keywords: "Sharpen the Saw, SSD wear, AI coding agents write too much, premature SSD wear, soldered SSD, Mac SSD not replaceable, S.M.A.R.T., smartctl, NVMe percentage used, data units written, wear forecast, move work to Linux, replaceable drives, Arch Linux, RAM disk, cargo target directory, manage-disk-wear, spot the differences, compare a 3D model with a reference photo, console-3D, refining 3D models, Tonnetz, chords on a torus, neo-Riemannian P L R, music-pipe-rs, APL REPL in Forthlet, Glyph! macro, monadic and dyadic glyphs, ambivalent functions, niladic functions"
abstract: "Four things started this week, all works in progress. Some AI coding agents write huge amounts of data on every request, enough to wear out an SSD early; the SSDs in my Macs can't be replaced, and the drives in my Linux machines can. So a new repository, manage-disk-wear, measures the wear on every drive I have and moves the heavy writing from the Macs to Linux where it can, keeping only the work that needs Apple Silicon's GPU on the Macs. Its first catalog, of four machines, shows the two Macs taking almost all the writing. And a Spot The Differences tool, to help refine the 3D models of console-3D: it puts a model's render beside the reference photo it is meant to match, so the differences can be found and fixed one at a time; a browser page first, then a desktop app. And a third: a Tonnetz, the lattice of chords, as a keyboard and a 3D torus, for music-pipe-rs. And a fourth: an APL REPL in Forthlet, where a Glyph! macro gives each glyph its monadic and dyadic meanings."
series: "Sharpen the Saw Sundays"
series_part: 24
date: 2026-12-20 00:15:00 -0800
repo_urls:
  - url: "https://github.com/sw-cli-tools/manage-disk-wear"
    title: "manage-disk-wear"
  - url: "https://github.com/softwarewrighter/console-3D"
    title: "console-3D"
  - url: "https://github.com/softwarewrighter/music-pipe-rs"
    title: "music-pipe-rs"
  - url: "https://github.com/sw-vibe-coding/forthlet"
    title: "forthlet"
books:
  - title: "The 7 Habits of Highly Effective People"
    author: "Stephen R. Covey"
    year: 1989
    url: "https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People"
---


<img src="{{ '/assets/images/posts/block-spot-differences.webp' | relative_url }}" class="post-marker no-invert" alt="A spot-the-differences puzzle drawn as an old black-and-white cartoon: two nearly matching panels of a woman sawing a disk drive in half on a workbench, a puppy at her feet, posters on the wall, and five small differences between them" style="width: 205px;">

I recently learned that certain AI coding agents write huge amounts of data on every request, enough to wear out an SSD before its time. My Macs don't have removable SSDs, so this is concerning. My Linux systems all have replaceable hard drives and SSDs. It makes more sense to manage the wear by moving work from the Macs to Linux where possible, and to keep the work that needs Apple Silicon's GPU on the Macs.

A new repository, manage-disk-wear, does that: it measures the wear on every drive I have and moves the heavy writing to drives that are cheap to replace.

Four things this week, all works in progress today. Besides the disk wear, a Spot The Differences tool, to help me refine the 3D models in console-3D; a Tonnetz, the lattice of chords, as a 2D keyboard and a 3D donut; and an APL REPL in Forthlet.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Repository** | [manage-disk-wear](https://github.com/sw-cli-tools/manage-disk-wear) (in progress) |
| **Fleet wear** | [docs/wear-summary.md](https://github.com/sw-cli-tools/manage-disk-wear/blob/main/docs/wear-summary.md), [docs/issues.md](https://github.com/sw-cli-tools/manage-disk-wear/blob/main/docs/issues.md) |
| **The plan** | [docs/plan.md](https://github.com/sw-cli-tools/manage-disk-wear/blob/main/docs/plan.md) |
| **3D models** | [console-3D](https://github.com/softwarewrighter/console-3D), [its live demo](https://softwarewrighter.github.io/console-3D/live/) |
| **Music** | [music-pipe-rs](https://github.com/softwarewrighter/music-pipe-rs) |
| **Tonnetz demo** | [the Tonnetz page](https://softwarewrighter.github.io/music-pipe-rs/tonnetz/) (live, in progress) |
| **APL in Forthlet** | [docs/apl-repl.md](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/apl-repl.md), [the live demo](https://sw-vibe-coding.github.io/forthlet/), [Forthlet, Tuplet Lowered to Forth](/2026/12/11/rabbit-hole-forthlet-tuplet-in-forth/) |
| **The series** | [Sharpen the Saw: every post](/series/#sharpen-the-saw-sundays) |
| **"Sharpen the Saw"** | [The 7 Habits of Highly Effective People](https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People) (Stephen Covey) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Why it matters

An SSD can be written only so many times before it wears out, and its maker rates it for a total amount of writing. Every drive reports how far along it is through S.M.A.R.T., its self-monitoring data: an NVMe drive gives a percentage used, the spare capacity left, and the total data written.

On a MacBook Pro the SSD is soldered to the board; on a Mac Studio it is a proprietary module. When it wears out, the repair is expensive. The Linux machines take ordinary drives that I can swap in an afternoon. So the cheap drives should take the heavy writing: build output, agent logs, scratch workspaces and downloads. The Macs keep what only they can do: native Apple builds and the work that needs Apple Silicon's GPU.

My measurements are unscientific estimates. The first month, I used less than 2% of my SSD's estimated life. As my usage increased, I used more than 12% in five months, so I am averaging over 2% a month. At 2% a month, a Mac's SSD would last about four years, and I want to make sure the wear on its expensive-to-replace SSD stays under 2% a month.

It will be interesting to see how much life is left on all my other Linux server drives. You cannot manage what you cannot measure, so this tool will provide the measurements I need and the tools to let me control which drives get used.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The plan

The repository is written in Rust and built in five stages, each a saga of small steps for an AI coding agent. The Linux side comes first, since the Mac side depends on it.

| Saga | What it delivers |
|------|------------------|
| 1. Linux telemetry | read every drive's wear with `smartctl`, keep a history and forecast when each drive reaches 50, 80 and 100% |
| 2. Linux workers | build, test and clean-up jobs that agents can start on a Linux machine, writing only to its removable drive |
| 3. Dashboard | one page of wear and work placement for every machine, including the ones switched off (with when each was last seen) |
| 4. Mac offload | builds on a Mac run in a RAM disk; the results are copied to a Linux drive and the RAM disk is released |
| 5. Shadow and farm | a second copy of the dashboard on a Mac, and a build farm: Linux builds on Linux, Apple builds on a Mac |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## So far

<figure class="outdent-right">
<img src="{{ '/assets/images/posts/block-glass-disk.webp' | relative_url }}" class="no-invert" alt="A hard disk drive made of clear glass: its platter, the hub with six holes, and the arm that reaches across the platter, all transparent" style="width: 260px;">
</figure>

Eight steps of the first saga are done, and the ninth, a baseline of every machine, is under way. The `smartctl` probe reads NVMe, SATA and USB-attached drives; a store keeps each drive's history; and `wearctl capture` records a drive's wear on Linux and on macOS alike. Today it caught up with four machines: two Macs and two Arch Linux servers.

| Machine | Drive | Wear | Written | GB per hour on |
|---------|-------|------|---------|----------------|
| MacBook Pro, M1 Max | 1 TB internal, soldered | 12% | 142.5 TB | 23.3 |
| Mac Studio, M1 Ultra | 1 TB internal, proprietary | 2% | 36.9 TB | 23.2 |
| Arch server, dual Xeon | 2 TB NVMe, replaceable | 0% | 0.99 TB | 0.52 |
| Arch workstation | 2 TB NVMe, replaceable | 0% | 0.42 TB | not reported |

The writing lands almost entirely on the two drives that can't be replaced. Both Macs write about 23 GB for every hour they are on, about 45 times the busier Arch NVMe drive; together the two Arch NVMe drives have taken under 1.5 TB, against 179 TB on the Macs. The MacBook Pro's drive is the most worn: 12% after 142.5 TB, which points to a rated life near 1.2 PB. The Mac Studio's 2% is still too coarse to estimate from.

The first captures said the opposite: the Arch drives looked heavily written, 211 TB and 494 TB. The code counted an NVMe data unit as 256 MB; the NVMe spec makes it 512,000 bytes, so every NVMe figure was 500 times too high. It was caught by checking against the total that `smartctl` itself prints, and a test-first fix corrected the probe and the records. The baseline turned up other things to watch, too: the Arch server's two SAS hard drives run hot, 60 °C and 55 °C, after about 6.7 years powered on, which makes them the first to retire, though they show no defects yet.

So the first move is clear: Rust `target/` trees and caches come off the two Macs' internal SSDs and onto the Arch NVMe drives. Still to come in this saga: forecasting each drive's wear from repeated captures, SAS drive support, the full `wearctl` command, and scheduled collection on an Arch machine. Then the point of the tool: handing work to the machines whose drives have the least wear and are the cheapest to replace.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Spot the differences
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/saw-24-spot-differences-2741.webp' | relative_url }}" class="no-invert" alt="The Spot The Differences page for the IBM 2741 APL terminal: on the left, a photo of a real 2741 with a red circle drawn around the left side of its keyboard; on the right, the 3D model from a matching camera; above them the note typed for the circled difference, Keyboards look different" style="width: 300px;">
<figcaption>The tool in use (click to enlarge): a circle on the photo, and what is wrong there. Photo: <a href="https://commons.wikimedia.org/wiki/File:IBM_2741_Communications_Terminal.jpg">IBM 2741 Communications Terminal</a> by Oscar.nierstrasz, <a href="https://creativecommons.org/licenses/by-sa/4.0">CC BY-SA 4.0</a>, via Wikimedia Commons; resized, shown in a screenshot.</figcaption>
</figure>

The second tool is for [console-3D](https://github.com/softwarewrighter/console-3D), my procedural 3D models of old equipment: IBM terminals and consoles, a keypunch, a TRS-80, an IBM PC, the COR24-TB board and a MacBook Pro, all in [the live demo](https://softwarewrighter.github.io/console-3D/live/). Each model is refined against reference photos, one feature at a time: match the photo's camera, compare the views, keep the change only if it is better and nothing else got worse. The hard part is the looking. A render can be close to its photo and still be wrong in a dozen small places.

So a Spot The Differences tool, like the puzzle: a model's render beside the reference photo it is meant to match, to find what differs and fix it, one difference at a time. It was built today, as a browser page, a working tool for refining the models rather than a demo. Press on the photo where the model differs and drag to size a circle, say what is wrong there and how it should be (color, shape, spacing, a part missing or extra), and save it as a short text file: which photo, where the circle is, and the note. The model beside it is the real 3D model, opening at the photo's camera, and it turns, so it can be checked from any side; a comparison can crop the photo, or hide or frame parts of the model. The photos are openly licensed ones, each credited beside it, and the IBM 1130 and IBM 5100 models joined the comparisons this evening.

It is already paying off: the first notes from it fixed the 3279's keyboard, the pin headers and USB connector of the COR24 board, and the recessed fronts of the PC's two monitors. Later it becomes a desktop app, in Rust with Tauri.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Chords on a donut

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/saw-24-tonnetz-page.webp' | relative_url }}" class="no-invert" alt="The Tonnetz page playing Pachelbel's Canon in D: on the left the flat Tonnetz keyboard of labeled notes and colored triangles, the A major chord A, E, C sharp lit in yellow, and an 88-key piano under it with that chord's keys marked; on the right a wireframe torus with the chords played so far shaded on it; below, the path of chords D, A, Bm, F#m, G, D, G, A with the P, L and R steps between them" style="width: 300px;">
<figcaption>The Tonnetz page playing Pachelbel's Canon (click to enlarge).</figcaption>
</figure>

The third is for [music-pipe-rs](https://github.com/softwarewrighter/music-pipe-rs), my music pipeline in Rust: a [Tonnetz](https://softwarewrighter.github.io/music-pipe-rs/tonnetz/) (a new live demo), Euler's lattice of notes and chords, from 1739. Each step to the right is a fifth, and the diagonals are a major third and a minor third. Every triangle is a triad, a major or minor chord, and two triangles that share an edge are chords that share two notes. Moving one note of a chord by a semitone or a tone gets to its neighbors, the three moves music theory calls P, L and R.

With only 12 notes, the lattice repeats both ways: three major thirds, or four minor thirds, or twelve fifths come back to the same note. Glue its repeating edges together and it is a torus, a donut.

The [live page](https://softwarewrighter.github.io/music-pipe-rs/tonnetz/), first published this morning and reworked since, still in progress, shows both. The flat Tonnetz is a keyboard: click a triangle and its chord plays, and the pitch rises to the right as on a piano, a fifth a column, from A0 to B7, with a minor third a row; an 88-key piano under it shows the keys each chord holds. The torus is that keyboard glued up, a wireframe donut with 96 chord triangles, every major and minor triad four times, in four octaves, and it lights up and turns to the chords of a progression as it plays: a preset, a classical one such as Pachelbel's Canon, or your own, such as `C Am F G`. Below them, the path of the chords, with the shortest P, L and R steps between each two.

The music theory is an X_eTaL program, compiled to WebAssembly and run in the browser: the notes of each chord, its neighbors, the shortest P, L and R walk between two chords, the nearest copy of the next chord on the torus, and the mesh of the torus. The page only draws the answers, with Three.js, and plays the chords, built from 84 piano notes that music-pipe-rs renders ahead of time.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## An APL in Forthlet
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/saw-24-forthlet-apl-glyphs.webp' | relative_url }}" class="no-invert" alt="The Forthlet live demo's terminal after its APL example: three glyph lines, V[ 2 3 4 ] 24 ⍳ ⍴ ⎕ printing 1 to 24 as two 3 by 4 planes, 3 ⍳ 3 ⍳ ∘.= ⎕ printing a 3 by 3 identity matrix, and V[ 3 1 4 1 5 9 2 6 ] ⍋ ⎕ printing 2 4 7 1 3 5 8 6" style="width: 300px;">
<figcaption>Postfix APL glyphs in the live demo (click to enlarge): a reshape, an outer product and a grade.</figcaption>
</figure>

The fourth is in [Forthlet](https://github.com/sw-vibe-coding/forthlet), my Forth-based implementation of Tuplet, a tuple-first language. It already has an APL of any rank, but spelled as Forth: postfix, `V[ 1 2 3 ]` for a vector, and a different verb name for each meaning of a glyph. Its example also gives glyphs as postfix Forth aliases, one meaning each: `V[ 2 3 4 ] 24 ⍳ ⍴ ⎕` reshapes 1 to 24 into two 3 by 4 planes, and `3 ⍳ 3 ⍳ ∘.= ⎕` is the 3 by 3 identity matrix. It is in the [live demo](https://sw-vibe-coding.github.io/forthlet/)'s examples. Today's work is an APL REPL: a session that reads ordinary APL lines, such as `+/⍳10` or `(⍳3)∘.×⍳4`, and evaluates and prints them.

In APL one glyph has two meanings: `⍴` alone gives a shape, and with a value on its left it reshapes. A `Glyph!` macro mints the table of them. Each line names a glyph, its monadic meaning and its dyadic meaning, `_` for none, and each meaning is an ordinary Forthlet verb, so its arity is checked like any other verb's:

```
Glyph! ⍴  Shape     Reshape
Glyph! ⍳  Iota      _
Glyph! -  Neg       Sub
Glyph! ×  Sign      Mul
```

The parser, not the stack, chooses: the dyadic meaning when a value stands to the glyph's left, the monadic one otherwise, and a missing meaning is an error (`⍳ has no dyadic meaning`), never a guess. A glyph with both meanings is what APL calls ambivalent. Niladic functions don't need the macro: a verb with no arguments, such as `Glider`, is called where it is named, and its registered arity of zero settles it. The operators `/ \ ¨ ∘. .` map to macros Forthlet already has, so the first `+.×` in a line mints a new verb, and later lines reuse it. The plan is in [docs/apl-repl.md](https://github.com/sw-vibe-coding/forthlet/blob/main/docs/apl-repl.md); every result is to be checked against a real APL.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

The point is not to stop using AI coding agents; they have only recently helped me finish many things. It's to let them write where writing is cheap, and to know, from measurements and not guesses, how long each drive has left. For the 3D models it is the same idea: find the differences side by side, not by guessing. The other two are for fun, and for learning: chords you can see on a donut, and APL's glyphs read by a Forth.

Two smaller saws, too. With several agents now working in parallel, each on a saga of its own, [agentrail](https://github.com/sw-vibe-coding/agentrail-rs) needed new features to keep them apart: when two lanes of work merge into one saga and leave two steps with the same number, `agentrail renumber` finds them and gives one a free number, and steps can now be named by their slug instead of a number that may be shared.

[sw-install](https://github.com/sw-vibe-coding/sw-install), which puts my tools on my PATH, gained a check for missing updates today. `sw-install --check` asks each installed tool when and at which commit it was built, asks GitHub for the latest commit of the tool's repository, and lists the tools built before that commit, with both dates, as ones that may need an update. It also flags a tool built after the latest commit but from a different one, from a clone that was never pulled, say. With `-v` it lists the up-to-date tools too.
