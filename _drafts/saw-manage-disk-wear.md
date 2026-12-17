---
layout: post
title: "Saw #24: Saving the Mac's SSD from AI Coding Agents"
categories: [tools]
tags: [sharpen-the-saw, ssd, disk-wear, smart, smartctl, nvme, ai-coding-agents, macos, apple-silicon, arch-linux, rust, cli, agentrail]
keywords: "Sharpen the Saw, SSD wear, AI coding agents write too much, premature SSD wear, soldered SSD, Mac SSD not replaceable, S.M.A.R.T., smartctl, NVMe percentage used, data units written, wear forecast, move work to Linux, replaceable drives, Arch Linux, RAM disk, cargo target directory, manage-disk-wear"
abstract: "Some AI coding agents write huge amounts of data on every request, enough to wear out an SSD early. The SSDs in my Macs can't be replaced; the drives in my Linux machines can. So a new repository, manage-disk-wear, is measuring the wear on every drive I have and moving the heavy writing from the Macs to Linux where it can, keeping only the work that needs Apple Silicon's GPU on the Macs. So far: the plan, and the first step of measuring."
series: "Sharpen the Saw Sundays"
series_part: 24
date: 2026-12-20 00:15:00 -0800
repo_urls:
  - url: "https://github.com/sw-cli-tools/manage-disk-wear"
    title: "manage-disk-wear"
books:
  - title: "The 7 Habits of Highly Effective People"
    author: "Stephen R. Covey"
    year: 1989
    url: "https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People"
---

<!-- DRAFT (2026-12-16), Mike: "let's work on the Saw draft for Sunday, new repo manage-disk-wear is a result of me learning that
     certain AI coding agents write huge amounts of data on every request, causing excessive premature wear to SSDs. Since my Macs do
     not have removable SSDs, this is concerning. My Linux systems all have replaceable hard drives and SSDs; it makes more sense to
     manage the wear by moving work from Mac to Linux where possible, keeping Apple Silicon GPU-related work tied to Macs."
     Written from sw-cli-tools/manage-disk-wear at ece0ee2 (docs/plan.md; Saga 1, step 1 of 6 done). Agents are not named (Mike's
     "certain AI coding agents"); no write volumes are quoted until Mike measures them. Hostnames from the plan left out.
     Lead image: Mike's block-glass-disk.jpg (Dropbox), green keyed to transparency, no-invert.
     TODO: any measured numbers (bytes written per request, a drive's wear rate); other saws this
     week, if any; re-check the repo's progress before Sunday; Mike's go. -->

<img src="{{ '/assets/images/posts/block-glass-disk.webp' | relative_url }}" class="post-marker no-invert" alt="A hard disk drive made of clear glass: its platter, the hub with six holes, and the arm that reaches across the platter, all transparent" style="width: 205px;">

I recently learned that certain AI coding agents write huge amounts of data on every request, enough to wear out an SSD before its time. My Macs don't have removable SSDs, so this is concerning. My Linux systems all have replaceable hard drives and SSDs. It makes more sense to manage the wear by moving work from the Macs to Linux where possible, and to keep the work that needs Apple Silicon's GPU on the Macs.

A new repository, manage-disk-wear, does that: it measures the wear on every drive I have and moves the heavy writing to drives that are cheap to replace.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Repository** | [manage-disk-wear](https://github.com/sw-cli-tools/manage-disk-wear) (just started) |
| **The plan** | [docs/plan.md](https://github.com/sw-cli-tools/manage-disk-wear/blob/main/docs/plan.md) |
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

The first step of the first saga is done: the scaffold of the wear-telemetry component, with its four crates (a probe, a store, a forecast and the `wearctl` command) and its configuration, a list of machines and the wear thresholds to alert on. The next step reads a drive's wear with `smartctl` and turns the different formats of NVMe, SATA and USB-attached drives into one report.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

The point is not to stop using AI coding agents; they have only recently helped me finish many things. It's to let them write where writing is cheap, and to know, from measurements and not guesses, how long each drive has left.
