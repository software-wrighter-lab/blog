---
layout: post
title: "Array Languages #43: Errors, Assertions, and Never in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, errors, assertions, panic, traps, never-type, video, teaching]
keywords: "X_eTaL errors, PANIC, SIGNAL, EXIT, the Never type, traps, TRAP, RECOVER, HALT, RETRY, try catch finally, assertions, array languages video series"
abstract: "Forty-third in the Array Languages series, and the last of 2026: the episode of the video series that teaches array programming with X_eTaL takes up errors, assertions, and Never. It starts where the last episode left off, with a function that stops on a negative age and a trap that recovers from a missing file, and is built step by step, run after every step."
series: "Array Languages"
series_part: 43
date: 2026-12-20 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-19), Mike: "check -video for starting next video (the last one in the series this year; we are starting a new series after
     this, tomorrow's, video)".
     Topic from X_eTaL-video .agentrail/steps/031-al-19-errors/prompt.md (1752696) and plan row 19: errors, assertions, and Never. Starts as
     the episode 22 preview did (u:a_ge panics on a negative age; a trap recovers from a missing file; both run here at the pin from
     al-18-boxes/next). []P_ANIC, []S_IGNAL, []E_XIT, the Never type, traps ([]T_RAP, []R_ECOVER, []H_ALT, []R_ETRY), the System macros
     (t_ry<, c_atch<, f_inally<), assertions as at the pin. The plan (uncommitted in Mike's checkout): the last episode of 2026; its Next time
     says the series pauses and resumes in 2027 with strings and glyphs (g_lyphs), after the Stack Languages series.
     No lesson files yet (lessons/al-19-errors not in the repo at 1752696). Lead image: Mike's block-bosch-chutes.jpg (Dropbox), a full painting, used as-is (800px WebP), no-invert.
     Same date as Saw #24 (Sunday 12/20).
     TODO: everything below the resource box is a skeleton; rewrite from outline.md, the stages and the finished program
     when pushed, rendered with X_eTaL-video's bin/xetal render and every step run; the Code links (lessons/al-19-errors); the title (from
     the video's); video_url, video_title, the Video row; Takeaways with the feature table; the finished program; the closing (the pause,
     no link to the new series until its first post is out); Mike's go. -->

<img src="{{ '/assets/images/posts/block-bosch-chutes.webp' | relative_url }}" class="post-marker no-invert" alt="A dark, strange painting of a chutes-and-ladders board in green, cream and orange squares, with long orange chutes sliding down it and wooden ladders up, small odd figures climbing and falling, and eyes on stalks and towers with eyes all around" style="width: 205px;">

The latest episode of my video series on array programming, and the last of this year, is about errors, assertions, and Never: how an X_eTaL program stops when something is wrong, how it catches a failure and carries on, and the type of a value that never arrives. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | TODO: the lesson (lessons/al-19-errors) once pushed, [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Arrays of Arrays in X_eTaL](/2026/12/19/array-languages-xetal-video-boxes/), [Tuples and Data Files in X_eTaL](/2026/12/18/array-languages-xetal-video-tuples-xtln/), [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A function that stops

From the end of last time: an age is never negative, so `ᵘa̲ge`{:.language-xetal} stops the program when it gets one, after giving 42 for a good one:

```xetal
ᵘa̲ge ← { a → a < 0 ? ⎕P̲ANIC "an age is never negative"◆ a }
ᵘa̲ge 42
ᵘa̲ge -1
```

```
42
error[panic]: an age is never negative
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Catching a failure

And a trap that catches a missing file and carries on with a value of its own:

```xetal
'{ @ → ⎕N̲GET "no/such/file" } ⎕T̲RAP '{ e → ⎕R̲ECOVER "no file, so nothing" }
```

```
no file, so nothing
```

TODO: the steps of the lesson, from its outline: signals, exit codes, Never, the other traps (halt, retry), try, catch and finally, assertions.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

TODO: a summary, the exercise, and the close of the year: the series pauses here and resumes in 2027 with strings and glyphs.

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
