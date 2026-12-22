---
layout: post
title: "Stack Languages #4: Loops and Recursion"
categories: [programming-languages, stack-languages, forth, video]
tags: [stack-languages, forth, cor24, cor24-forth, forthlet, loops, recursion, begin-until, do-loop, video, teaching]
keywords: "Forth loops, BEGIN UNTIL, BEGIN WHILE REPEAT, AGAIN, DO LOOP, +LOOP, ?DO, I J, LEAVE, UNLOOP, RECURSE, Forth recursion, COR24 Forth, Forthlet, stack languages video series"
abstract: "Fourth in the Stack Languages series: loops and recursion. TODO once the lesson's outline is out."
series: "Stack Languages"
series_part: 4
date: 2026-12-23 00:15:00 -0800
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

<!-- DRAFT (2026-12-22), Mike: "for next sl video 1st para: .../block-recursive-stacks.jpg (for tomorrow's planned post)".
     A stub: the lesson (X_eTaL-video lessons/sl-04-*) has no outline yet. Words per docs/stack-languages-video-series-plan.md:
     BEGIN UNTIL WHILE REPEAT AGAIN DO LOOP +LOOP ?DO I J LEAVE UNLOOP RECURSE.
     Lead image: Mike's block-recursive-stacks.jpg (2026-12-22), a full scene, used as is, 600px.
     Before publishing: write the body from the outline, rerunning every line (COR24 Forth via scripts/forth.sh, Forthlet via
     forthlet/forth/target/release/forthlet, Reva via reva); the abstract; video_url, video_title and the Video row. -->

<img src="{{ '/assets/images/posts/block-recursive-stacks.webp' | relative_url }}" class="post-marker no-invert" alt="A dreamlike scene of stacks within stacks: towers of carved blocks with doorways opening onto more stairs and doorways, stacks of cards and poker chips, and glowing spirals rising from a coiled purple form, with a teacup, an eye, a moth and a crystal caught in the loops" style="width: 205px;">

The fourth episode of the stack languages series is about loops and recursion: words that run again and again, and a word that runs itself. TODO, the rest of the lede once the lesson's outline is out.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Try it** | [COR24 Forth in the browser](https://sw-embed.github.io/web-sw-cor24-forth/) |
| **Code** | [sw-cor24-forth](https://github.com/sw-embed/sw-cor24-forth), [web-sw-cor24-forth](https://github.com/sw-embed/web-sw-cor24-forth), [Forthlet](https://github.com/sw-vibe-coding/forthlet) |
| **Related posts** | [What Is a Stack Language?](/2026/12/20/stack-languages-video-what-is-a-stack-language/), [Words](/2026/12/21/stack-languages-video-words/), [Flags and Decisions](/2026/12/22/stack-languages-video-flags/) |
| **The series** | [Stack Languages: every post](/series/#stack-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Last time, and today

[The last episode](/2026/12/22/stack-languages-video-flags/) was about flags and decisions: comparisons, true and false, and `IF ELSE THEN`. This one is about repeating: loops, and recursion.
