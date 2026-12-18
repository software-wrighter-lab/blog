---
layout: post
title: "Array Languages #41: Tuples and Data Files in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, tuples, structured-data, xtln, data-files, pattern-matching, configuration, json, video, teaching]
keywords: "X_eTaL tuples, tuple types, tuple patterns, match, structured data, .xtln files, X_eTaL notation, data only, xetal data, settings file, field, XGET, XPUT, JSON, array languages video series"
abstract: "Forty-first in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL takes up tuples and structured data. It starts with a pair, (\"port\", 8080), and builds step by step, run after every step: tuple literals and their types, patterns, a function that returns a tuple, matching, and the type error a wrong tuple gives. Then .xtln files, X_eTaL notation that holds only data: a settings file shown with its types, read by a program that picks out one field, written back, and turned into JSON."
series: "Array Languages"
series_part: 41
date: 2026-12-18 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-17), Mike: "start draft for tomorrows al video al series post, using block-notations.jpg"; "see -video repo for topic, outline later".
     Topic from X_eTaL-video .agentrail/steps/029-al-17-tuples/prompt.md (8ae7cd3) and plan row 17: tuples and structured data with .xtln;
     starts with ("port", 8080), ends with settings.xtln shown by xetal data --types and read with d_ata< and f_ield< (8080). Tuples: literal,
     type, patterns, a function giving a tuple, m_atch, the tuple type error; .xtln: xetal data, d_ata< and f_ield<, []X_GET with its type check,
     []X_PUT, --json. No lesson files yet (lessons/al-17-tuples not in the repo at ec5a413).
     Lead image: Mike's block-notations.jpg (Dropbox), a full drawing, used as-is (800px WebP), no-invert.
     TODO: everything below the resource box is a skeleton from the step prompt; rewrite from the outline, stages and head program when
     pushed; render every block with X_eTaL-video's bin/xetal render and run every step; the Code links (lessons/al-17-tuples) once pushed;
     the title (from the video's); video_url, video_title, the Video row; the date by the upload (12/18 a guess); Takeaways;
     the finished program; next time (plan row 18: arrays of arrays, boxes, d_isclose); Mike's go. -->

<img src="{{ '/assets/images/posts/block-notations.webp' | relative_url }}" class="post-marker no-invert" alt="A drawing on old paper: an exploded view of a set of nested wooden boxes with a latch, gears and a spring, each part labeled with its size and material, a chart of opening force, a checklist of things to test, and a woman sketched at the bottom, thinking" style="width: 205px;">

The latest episode of my video series on array programming is about tuples and structured data. A tuple holds a few values of different kinds together, like a name and a number, and a file of X_eTaL notation holds only data: settings a program can read, check and write. It starts with one pair, ("port", 8080), and ends with a settings file read by a program that finds the port. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | TODO: the lesson (lessons/al-17-tuples) once pushed, [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/), [Your First X_eTaL Program](/2026/12/16/array-languages-xetal-video-first-program/), [X_eTaL Tools](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A pair

TODO: the tuple ("port", 8080), as a literal, and its type.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Taking a tuple apart

TODO: patterns; a function that returns a tuple; matching.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## When the tuple is wrong

TODO: the tuple type error, and the fix.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A file of data

TODO: settings.xtln, X_eTaL notation that holds only data; `xetal data --types`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Reading the settings

TODO: reading the file and picking out a field (8080); reading with a type check.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Writing it back, and JSON

TODO: writing data out; `--json`.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

TODO: a summary, an exercise if the video gives one, and next time (arrays of arrays, from the next-time slides).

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

TODO: the finished program and settings.xtln, rendered, with links to the files as typed.
