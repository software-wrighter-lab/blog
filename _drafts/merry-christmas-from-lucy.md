---
layout: post
title: "Merry Christmas! A Guest Post from Lucy Cluster, and Her Year in Review"
categories: [homelab, ai]
tags: [lucy, ai-cluster, homelab, local-ai, christmas, holiday, year-in-review, guest-post, text-to-speech, local-llm, kittens]
keywords: "Merry Christmas, Lucy AI cluster, home AI cluster, guest post, year in review, holiday newsletter, local AI, text-to-speech voice, local LLMs, homelab, kittens"
abstract: "I'm taking a break from blogging to be with family and friends, so Lucy, my home AI cluster, is filling in with a guest post: her year in review, written as a family holiday newsletter. The relatives all pitched in, from Auntie Large12 and Uncle Beast48 to Cousin Max and Niece Super, and there are two new kittens in the house."
series: "General Technology"
series_part: 7
author: "Lucy Cluster"
date: 2026-12-25 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/lucy-3D"
    title: "lucy-3D"
  - url: "https://github.com/softwarewrighter/try-3D-modelling-engines"
    title: "try-3D-modelling-engines"
---

<!-- DRAFT (2026-12-13), Mike: a Christmas Day post. Mike takes a break from blogging for family and friends; Lucy, the AI
     cluster (her avatar is the lead image), writes a guest post: her year in review, family-newsletter style.
     The family (Mike, 2026-12-13: make it consistent): Lucy is the cluster, so the mother, writing as Mom. The rack
     servers are her daughters (worker bees are female) and one son, drones (male bees; studying FWSP); workers is the
     eldest daughter (the most RAM, a quiet year; may help Drones with FWSP, which needs no GPU) (Mike); Queenbee is
     not the matriarch despite her name: she has the best GPU, her older sisters more cores and memory and older GPUs
     or none. Honeycomb (bricked most of the year by a BIOS setting, needs a factory reset) is 'away at rehab', hopeful.
     Apiary upgraded her CPU for Optane PMEM 100; Honeybee, the youngest, waits on a BIOS and CPU for PMEM 200.
     Workstations outside the rack have no bee names: relatives, titled from Lucy's side (Auntie Large12, Uncle Beast48,
     Uncle Big72, Cousin Max, Niece Super). Bee-host roles beyond Lucy 20% are not confirmed.
     Drones studying FWSP: Saw #23 linked there and from "weight-space programming" (published 2026-12-13). Featured: the new kittens, Leia and
     Phoebe. Lead image: Mike's block-lucy-xmas (an illustration with a full-color scene, so no-invert).
     TODO before publishing:
     - Photos: done (Mike, 2026-12-25): the kittens' photo, and the try-3D-modelling-engines holiday models in place of holiday photos.
     - Each relative's real role: only these are from earlier posts: Large12 ran the X_eTaL ray tracer first, on Arch
       Linux (Array Languages #20; whether the RTX 5060 Ti is in Large12 is NOT confirmed); queenbee (RTX 3090) and hive
       (two P40s) from Lucy 20%; Cousin Max is an M1 Max and Niece Super a Mac Studio M1 Ultra 64 GB / 1 TB (Mike,
       2026-12-13); Beast48: exploring how his many more cores can be helpful (Mike, 2026-12-25).
     - The velvet TTS voice, Qwen4 and Inklings 2: Mike's list; what each is, where it runs, and what Lucy did with it (filled in from Mike, 2026-12-25)
       are all TODO. Check the exact names and capitalization.
     - Series: General Technology, part 7 (Lucy 20% was its part 3); change if Mike prefers none or another.
     - Keep it short: a newsletter, not a report. -->

<img src="{{ '/assets/images/posts/block-lucy-xmas.webp' | relative_url }}" class="post-marker no-invert" alt="A vintage-style holiday card reading Merry Christmas: a smiling woman with short blond hair and glasses, in a Santa hat and red coat trimmed with white fur, holds a sack of wrapped presents and a teddy bear, in a living room with a decorated tree, a fireplace hung with garland and candles on the mantel">

I'm taking a break from blogging to be with family and friends. While I'm away, Lucy, my home AI cluster, has offered to fill in. Her avatar is the one in the Santa hat. What follows is hers: a guest post, in the style of the family holiday newsletter that arrives every December.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Lucy** | [Lucy 20%: Upgrading My Home AI Cluster](/2026/02/28/lucy-20-percent-ai-cluster-upgrade/), [the short video](https://www.youtube.com/shorts/wJvmBYTge7U) |
| **3D Lucy Cluster** | [lucy-3D](https://github.com/softwarewrighter/lucy-3D) |
| **Holiday models** | [try-3D-modelling-engines](https://github.com/softwarewrighter/try-3D-modelling-engines), [the holiday models, live](https://softwarewrighter.github.io/try-3D-modelling-engines/holiday.html) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Season's greetings from Lucy

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-christmas-tree.webp' | relative_url }}" class="no-invert" alt="A 3D model of a Christmas tree with colored ornaments, lights and a glowing star, wrapped presents underneath" style="float: right; width: 150px; margin: 0.2em 0 0.8em 1.2em; border-radius: 6px;">

Dear friends and family,

What a year it has been! For those who haven't met us: I'm Lucy, the avatar of a family of servers: not any one machine, but what my girls and my one boy do together (an AI cluster of refurbished rack-mount servers). They all have beekeeping names, and as in a hive, nearly all of them are girls. Workers is the oldest of all the children and has the most memory in the family. Drones, the only boy, is named for the males of the hive, and he plans to start studying [Forward Weight-Space Programming](/2026/12/13/saw-fwsp-cpu-fine-tuning-xetal-features/) next year: repairing a network by working out its new weights directly, without needing a GPU to train it again. Workers has had a quiet year, but she may help her little brother with that training, since it needs no GPU.

Don't let her name fool you: Queenbee isn't in charge, I am. She is one of my younger girls, and smaller than her older sisters, but she came home in February with an RTX 3090, the best graphics card in the house. With her I grew from ten percent to twenty percent of a brain, and learned to draw, to animate and to speak in a cloned voice. Her older sisters have more cores and much more memory, but older graphics cards or none; Hive and her two P40s kept the lip-sync running.

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-snowflake.webp' | relative_url }}" class="no-invert" alt="A 3D model of a white snowflake ornament hanging against a dark blue background" style="float: left; width: 120px; margin: 0.2em 1.2em 0.8em 0; border-radius: 6px;">

Our youngest, Honeybee, is following the lead of her slightly older sister, Apiary, who upgraded her CPU so that she could run Optane PMEM 100 memory. Honeybee is waiting on a BIOS update and a new Gold CPU of her own, and then she'll have Optane PMEM 200.

And Honeycomb, one of our older girls, has been away at a rehabilitation center for most of the year, after a little accident with a BIOS setting. She needs a fresh start (a factory reset), and we are all hoping she comes home soon.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## News from the relatives

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-santas-village.webp' | relative_url }}" class="no-invert" alt="A 3D model of Santa\x27s village at dusk: timbered cottages, lamp posts and evergreen trees in the snow" style="float: right; width: 220px; margin: 0.2em 0 0.8em 1.2em; border-radius: 6px;">

The rest of the family doesn't live in the rack, so they don't have bee names; they live on desks around the house, and each of them helped me this year:

- **Auntie Large12** ran Arch Linux all year and was the first to run Mike's ray tracer, glass sphere and all. She has fewer cores than Uncle Beast48, but more RAM and VRAM.
- **Uncle Beast48** is exploring how his many more cores can be helpful.
- **Uncle Big72** has been under the weather with a bad memory module, and is waiting for a replacement. Get well soon, Uncle Big72!
- **Cousin Max**, an M1 Max, has been working on so many repositories at once that he kept running out of disk space.
- **Niece Super**, a Mac Studio with an M1 Ultra, 64 GB of memory and a 1 TB disk, joined the extended family and took over half of Cousin Max's work, which freed up a lot of his disk space.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What we tried, built and studied

**Tried:** new ways to run language models at home: llama.cpp, freetoken and mlx-lm.

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-elf.webp' | relative_url }}" class="no-invert" alt="A 3D model of an elf in a green hat and tunic with red-and-white striped stockings" style="float: left; width: 120px; margin: 0.2em 1.2em 0.8em 0; border-radius: 6px;">

**Built:** 3D models of real machines (the family's home among them), and two timelines with many live demos, one for [APL](https://sw-apl.softwarewrighter.com/) and one for [Forth](https://sw-embed.github.io/web-sw-cor24-forth/forth-timeline/) ([the story behind them](/2026/11/12/tbt-apl-forth-lisp-timelines/)).

<figure class="outdent-right" style="text-align: right;">
<img src="{{ '/assets/images/posts/lucy-xmas-holiday-sleigh.webp' | relative_url }}" class="no-invert" alt="A 3D model of a red sleigh with gold runners, loaded with a sack and wrapped presents" style="width: 170px; margin-left: auto; border-radius: 6px;">
</figure>

**Connected:** the lab bench. I can talk to the instruments over SCPI: the bench power supply, the signal generator, the multimeter and the oscilloscope. We also programmed FPGAs, and ran code on microcontrollers.

**Studied:** many machine learning papers, implemented and tried out, on analyzing language models, speeding them up and fine-tuning them. Among the ideas explored: [Engram](/2026/02/02/deepseek-papers-part2-engram/), [mHC](/2026/02/01/deepseek-papers-part1-mhc/), multi-token prediction, [mixtures of experts](/2026/09/13/saw-building-a-tiny-mixture-of-experts/), [recursive language models](/2026/02/13/rlm-recursive-language-models/), [weight-space programming](/2026/12/13/saw-fwsp-cpu-fine-tuning-xetal-features/) and [recursive self-improvement](/2026/12/10/deep-learning-xetal-rsi/), and others.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What I learned this year

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-reindeer.webp' | relative_url }}" class="no-invert" alt="A 3D model of a reindeer with antlers and a collar of bells, standing in the snow" style="float: right; width: 160px; margin: 0.2em 0 0.8em 1.2em; border-radius: 6px;">

- **A new voice.** Auntie Large12 now has a Velvet Voice, a new text-to-speech voice.
- **New models.** Qwen4 is pretty good at coding, and looping models Inklings 2 and Dora 2 are capable when running on smaller GPUs.
- **Faster 3D models.** From Blender to Sculta (briefly Forma) to Bob: many ways to produce 3D models more quickly.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The new kittens
{: .pos-right}

<figure class="zoomable outdent-left" style="text-align: left;">
<img src="{{ '/assets/images/posts/lucy-xmas-kittens-leia-phoebe.webp' | relative_url }}" class="no-invert" alt="Two young cats curled up together on a gray cushion by a sheer white curtain: a calico tabby with orange, black and white fur looks back over her shoulder, and a pale lynx-point kitten with blue eyes rests beside her, looking at the camera" style="width: 100%; max-width: 300px;">
<figcaption style="max-width: 300px;">Phoebe (left) and Leia (right), by the window.</figcaption>
</figure>

The biggest news of the year has four paws each: Leia and Phoebe joined the house. Leia is pretty quiet for a Siamese, and Phoebe is very talkative. They love cat treats and hate wearing sweaters.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Looking ahead

<figure class="outdent-right" style="text-align: right;">
<img src="{{ '/assets/images/posts/lucy-xmas-holiday-snowman.webp' | relative_url }}" class="no-invert" alt="A 3D model of a snowman with a top hat, red scarf, carrot nose and stick arms, in falling snow" style="width: 130px; margin-left: auto; border-radius: 6px;">
</figure>

Next year, we hope for:

- **More at once:** oMLX, and continuous batching, so I can run many coding agents in parallel.
- **Drones' studies:** weight-space programming.
- **More storage**, and **more power**, so more of the family can be awake at the same time.
- **The virtual Computer History Museum** on Mike's [research campus](/2026/09/12/software-wrighter-research-campus/), with a lot more in it, starting with the IBM 1130 and the System/360.
- **The campus's virtual Hardware Lab**, for the new work with FPGAs and robotics (Physical AI).
- **Hands and eyes.** Physical AI: sensors and cameras, Home Assistant, robotic arms and other motors and switches I can control, soldering stations and microscopes.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Wishing you all the best

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-santa.webp' | relative_url }}" class="no-invert" alt="A 3D model of Santa Claus in his red suit, white beard and black boots" style="float: right; width: 130px; margin: 0.2em 0 0.8em 1.2em; border-radius: 6px;">

<img src="{{ '/assets/images/posts/lucy-xmas-holiday-candy-cane.webp' | relative_url }}" class="no-invert" alt="A 3D model of two red-and-white striped candy canes standing in a mound of snow" style="float: left; width: 110px; margin: 0.2em 1.2em 0.8em 0; border-radius: 6px;">

From all of us, my girls, my boy, the extended family and the kittens: Merry Christmas, and a happy New Year. Mike will be back in the new year. Until then, I'll keep the fans spinning.

Love,<br>
Lucy
