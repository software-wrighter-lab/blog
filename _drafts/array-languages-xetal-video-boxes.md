---
layout: post
title: "Array Languages #42: Arrays of Arrays in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, boxes, nested-arrays, enclose, disclose, each, video, teaching]
keywords: "X_eTaL boxes, arrays of arrays, nested arrays, enclose, disclose, each, tally disclose each, boxed texts, array languages video series"
abstract: "Forty-second in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL takes up arrays of arrays. It starts where the last episode left off, with a list of users held as boxes, and opens each box to count: 3 5 3. Built step by step, and run after every step."
series: "Array Languages"
series_part: 42
date: 2026-12-19 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-18), Mike: "prepare a draft for the video in the series; outline in progress, image in progress, just a placeholder for now,
     planned for publication tomorrow".
     Topic from X_eTaL-video .agentrail/steps/030-al-18-boxes/prompt.md (0f08ac5) and plan row 18: arrays of arrays, boxes, d_isclose, e_ach,
     '[t_ally d_isclose] e_ach; starts as the episode 21 preview did (the users as boxes; 3 5 3, run here from al-17-tuples/next at the pin);
     next time: plan row 19, errors, assertions, and Never. No lesson files yet (lessons/al-18-boxes not in the repo at 0f08ac5).
     Lead image: placeholder (scripts/placeholder-marker); Mike's image in progress.
     TODO: the lead image; everything below the resource box is a skeleton; rewrite from outline.md, the stages and the finished program
     when pushed, rendered with X_eTaL-video's bin/xetal render and every step run; the Code links (lessons/al-18-boxes); the title (from
     the video's); video_url, video_title, the Video row; Takeaways with the feature table; the finished program; Mike's go. -->

<img src="{{ '/assets/images/posts/placeholder-array-languages-xetal-video-boxes.webp' | relative_url }}" class="post-marker no-invert" alt="" style="width: 205px;">

The latest episode of my video series on array programming is about arrays of arrays. Last time, a list of users came out of a data file as boxes, each holding a text; this time the boxes are opened. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | TODO: the lesson (lessons/al-18-boxes) once pushed, [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Tuples and Data Files in X_eTaL](/2026/12/18/array-languages-xetal-video-tuples-xtln/), [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/), [Your First X_eTaL Program](/2026/12/16/array-languages-xetal-video-first-program/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A list of boxes

The users from last time: three texts, each in a box.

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

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Opening each box

Open each box and count:

```xetal
'[t̲ally d̲isclose] e̲ach w
```

```
3 5 3
```

TODO: the steps of the lesson, from its outline.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

TODO: a summary, the exercise, and next time (errors, assertions, and Never).

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

TODO: the takeaways and a table of the X_eTaL features the episode shows.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The finished program

TODO: the finished program, rendered, with links to the files as typed.
