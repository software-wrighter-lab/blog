---
layout: post
title: "Array Languages #37: Flow-Based Programming and Microservices in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, flow-based-programming, fbp, microservices, backpressure, scheduling, simulation, progressive-deployment, canary, load-balancing, video, teaching]
keywords: "X_eTaL flow-based programming, X_eTaL-FBP, J. Paul Morrison, information packets, bounded connections, backpressure, deterministic scheduler, Classical FBP Explorer, X_eTaL-microservices, service topology, load balancing, progressive deployment, canary release, rollback, heartbeats, microservices studio, array languages video series"
abstract: "Thirty-seventh in the Array Languages series: the December 14th episode of the video series that teaches array programming with X_eTaL covers flow-based programming and microservices. First, J. Paul Morrison's classical FBP in X_eTaL: processes passing packets through bounded connections, a network written as text and checked by the compiler, a scheduler that makes every run repeatable, and an explorer that shows where packets wait. Then microservices built on it: a whole distributed system described as data, with its policies as X_eTaL functions, a canary rolled back when its errors rise, and a studio that lays the system out and runs it."
series: "Array Languages"
series_part: 37
date: 2026-12-14 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=-TVyYnnAfXQ"
video_title: "Flow-Based Programming and Microservices in X_eTaL: Array Languages #17"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-FBP"
    title: "X_eTaL-FBP"
  - url: "https://github.com/softwarewrighter/X_eTaL-microservices"
    title: "X_eTaL-microservices"
books:
  - title: "Flow-Based Programming"
    author: "J. Paul Morrison"
    year: 1994
---

<!-- DRAFT (2026-12-14, second pass): checked against the final lesson, X_eTaL-video lessons/al-14d-fbp (lesson.json 14:49,
     27 scenes, 10497 frames = 5:50; uncommitted) and its review render (out/al-14d-fbp-landscape-remotion.mp4). Its numbers
     (backpressure 12 offered, 8 taken, 16 slots, full by second 4; bottleneck; balance 5 instances, 40 requests, stale least
     cost all to one; canary a fifth of traffic; poc stalls on 5% of calls, withdrawn in window 4 above 2%) are the narration's,
     checked against the render's frames and the READMEs. Images: three frames of the review render (frames 3800, 6800, 7800),
     cropped; the chart's colors checked against the run's table (blue generate->transform, red transform->filter, green
     filter->collect). The video names Paul Morrison. Earlier note follows.
     DRAFT (2026-12-14), Mike: the Monday array languages post, on the next video (flow-based programming and
     microservices, YouTube #17, plan row 14d). Written from the -video agent's outline (its session, 2026-12-14),
     which Mike approved there: "1 as planned; 2. y studio if it works; 50/50 split is okay". So: about half FBP,
     half microservices; the studio is in "if it works"; Next time is graphics (plan row 14e), previewing the GPU
     ray tracer and try-forma. No lesson.json, narration or title yet (step 025 in progress): check every section
     against the lesson once it exists, and drop the studio paragraph if the video drops it.
     Facts from X_eTaL-FBP 62795a7 and X_eTaL-microservices 4f95443 (READMEs). The FBP code block was run and rendered
     with X_eTaL-FBP's bin/xetal (XETAL_COMMIT bcdd3530) and XETAL_PATH = its libs plus work/libraries: every ⍝ result
     checked, including "capacity 12: upstream done by tick 6, the run still 16 ticks".
     Names: J. Paul Morrison and Chris Richardson are named as book authors already in Worth Reading #4 (2026-11-25),
     and in the repositories' READMEs; Morrison is named here, Richardson is not. Mike's go either way.
     Before publishing: video_url, video_title (verbatim, from title.txt), the Video row, the date if the video moves,
     Mike's go. Lead image: Mike's block-fbp-pipes (no-invert; not saw21-block-fbp, which Saw #21 uses). -->

<img src="{{ '/assets/images/posts/block-fbp-pipes.webp' | relative_url }}" class="post-marker no-invert" alt="Brass manifolds with pressure gauges and valves on a rusted workbench, joined by copper and steel pipes, some lit from inside with flowing amber and blue light">

The December 14th episode of my video series on array programming is about flow-based programming and microservices. First, J. Paul Morrison's classical flow-based programming, written in X_eTaL: processes passing packets through bounded connections, run tick by tick so every run repeats. Then microservices built on it: a whole distributed system described as data, its policies written as X_eTaL functions, and run in the browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Flow-Based Programming and Microservices in X_eTaL: Array Languages #17](https://www.youtube.com/watch?v=-TVyYnnAfXQ)<br>[![Video](https://img.youtube.com/vi/-TVyYnnAfXQ/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=-TVyYnnAfXQ) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Live pages** | [X_eTaL-FBP](https://softwarewrighter.github.io/X_eTaL-FBP/), [X_eTaL-microservices](https://softwarewrighter.github.io/X_eTaL-microservices/): the [simulator](https://softwarewrighter.github.io/X_eTaL-microservices/#simulator), the [proof of concept](https://softwarewrighter.github.io/X_eTaL-microservices/#poc), the [studio](https://softwarewrighter.github.io/X_eTaL-microservices/#studio) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-FBP](https://github.com/softwarewrighter/X_eTaL-FBP), [X_eTaL-microservices](https://github.com/softwarewrighter/X_eTaL-microservices) |
| **The book** | [Worth Reading #4](/2026/11/25/worth-reading-loosely-coupled-crime-scene/), on *Flow-Based Programming* and more |
| **Related posts** | [Math in X_eTaL](/2026/12/13/array-languages-xetal-video-math/), [Saw #21](/2026/11/29/saw-xetal-fixes-six-repos/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Flow-based programming

In flow-based programming, an application is a network of processes that run on their own and pass information packets through connections between named ports. The network is defined apart from the components it connects, so a component never names its neighbors. And every connection is bounded: when one is full, it holds its producer back. That is backpressure.

[X_eTaL-FBP](https://github.com/softwarewrighter/X_eTaL-FBP) writes this classical form in X_eTaL itself, as a set of libraries:

| Library | What it does |
|---|---|
| Connections | bounded connections: a queue of packets with a capacity, and what to do when it is full (block, drop the oldest, drop the newest, reject) |
| Packets | information packets with identity, their owner checked on every move |
| Networks | networks as data, checked while built; or written as text, and checked by the compiler |
| Scheduler | runs a network tick by tick, every packet accounted for, every event traced |
| Components | the standard components: generate, transform, filter, collect, copy, merge, router, batch, throttle, and more |
| Records | packets that carry X_eTaL data, with a schema written as text |
| Explorer | the Classical FBP Explorer: four processes, with rates and capacities to vary |

A network can be written as text. A misspelled process or port stops the compiler, before anything runs:

```xetal
"nw:" u̲se< "Networks"
n ← @ ⁿʷn̲etwork< r"
  gen: -> OUT
  sink: IN ->
  gen.OUT -> sink.IN [5]
"
"cn:" u̲se< "Connections"
(c, back) ← (ᶜⁿn̲ew (5, ᶜⁿBlock)) ᶜⁿs̲end 1 2 3
ᶜⁿd̲escribe c                                     ⍝ 3 of 5 slots occupied
"ex:" u̲se< "Explorer"
r ← ᵉˣe̲xplore (16, 4.0 4.0 4.0 0.5, 3 3 3)        ⍝ count, rates, capacities
ᵉˣs̲ummary r                                      ⍝ collect finished at tick 16
```

Backpressure, in numbers: a producer offers 12 packets a second, and its consumer takes 8. The connection holds 16, so it is full by second 4, and from then on 4 packets a second wait with the producer. A larger connection only delays that.

The scheduler runs a network tick by tick, and it is deterministic: every run is repeatable, so a run is a test, and its trace can be replayed. A producer that ignores backpressure keeps what does not fit and is blocked, so memory stays bounded and nothing is lost.

## Where the packets wait

<figure class="zoomable" style="float: right; width: 48%; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-fbp-explorer-occupancy.webp' | relative_url }}" alt="The Explorer's chart of connection occupancy per tick, from tick 1 to 16, 0 to 3 packets: the connection from generate to transform (blue) fills briefly and empties by tick 8, the one from transform to filter (red) by tick 11, and the one in front of collect (green) stays near full until it drains at tick 16">
<figcaption>The Explorer's occupancy chart, from the video: the connection in front of Collect (green) stays full longest.</figcaption>
</figure>

The [Classical FBP Explorer](https://softwarewrighter.github.io/X_eTaL-FBP/) is the first thing the live page offers: Generate, Transform, Filter and Collect, each at its own rate, each connection with its own capacity. Above, the first three handle four packets a tick and Collect one every other tick, so the connections fill back toward Generate, and the occupancy chart shows where packets wait, tick by tick.

Change a capacity and run it again. With room for 12 in front of Collect, everything upstream is done by tick 6, but the run still takes 16 ticks: a bigger buffer only moves the waiting. Make Collect faster instead, and the whole run is done by tick 6.

A network can also be used as one component: in the video, a cleaning stage is used twice, and the network is flattened before it runs, with the same numbers. And packets can carry any X_eTaL data. In the payroll demo, the employees' layout is written once, as text, and a macro writes the code that packs and unpacks it; the sales staff are kept, and given their monthly pay.

## Microservices, as data
{: .pos-left}

[X_eTaL-microservices](https://github.com/softwarewrighter/X_eTaL-microservices) is built on X_eTaL-FBP, and asks a question: can an array language describe a whole distributed system as data that can be run and analyzed, so the same description can be simulated, deployed, monitored, debugged and changed? The policies (where a transaction goes, when a version is rolled back) are pure X_eTaL functions over arrays; networking and processes come later, from Rust.

| Library | What it does |
|---|---|
| Topology | a service topology as data: dependency cycles, an outage's blast radius, deployment order, the critical path |
| Balance | which instance gets the next request: round robin, least outstanding, power of two choices, consistent hashing, and more |
| Rollout | which version gets a transaction: traffic splits, A/B cohorts, shadow, canary and blue/green, and when to roll back |
| Envelope | what travels with a transaction, and the five kinds of outcome that can come back |
| Health | whether a service and a path are healthy, from heartbeats mixed in with the real work |
| System | a whole distributed application as data: hosts, services, versions, instances and their connections |

In the video, Topology takes an order system as a matrix of who calls whom: what each outage takes down, the order to deploy in, in waves, and the slowest path of one order. And Balance sends 40 requests to five instances: least cost, on stale measurements, sends all 40 to one of them, and the other methods spread them out, each in its own way.

## A canary, rolled back
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/xetal-ms-canary-rolled-back.webp' | relative_url }}" alt="The progressive deployment simulator, canary tab: 1000 transactions a second, 20% to the candidate, a candidate error rate of 4.0% against a rollback limit of 2.0%; stable v1 gets 800 a second and candidate v2 200; the deployment state reads Rolled back, with 8.00 estimated candidate errors a second">
<figcaption>The simulator, from the video: a 4% error rate against a 2% limit, and the canary is rolled back.</figcaption>
</figure>

The [progressive deployment simulator](https://softwarewrighter.github.io/X_eTaL-microservices/#simulator) sets the traffic, the new version's share, its error rate and the rollback limit, for a canary, an A/B test or a shadow. Here a canary sends a fifth of the traffic to the new version; raise its error rate past the limit, and it is rolled back. Every number on the page comes from its X_eTaL program, shown beside it.

The [proof of concept](https://softwarewrighter.github.io/X_eTaL-microservices/#poc) is three services in a row, A calling B calling C. A new version of B goes out as a canary, among real transactions and heartbeats, and is watched window by window. In the video, the new version stalls on 5% of its calls; its error rate passes 2%, and it is withdrawn automatically, in window 4.

## The studio
{: .pos-left}

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/xetal-ms-studio.webp' | relative_url }}" alt="The studio: a client, web, calling A; services A v1, B v1 and v2, and C v1; three hosts on a grid, host-1 with A v1 and B v2, host-2 with two instances of B v1, host-3 with C v1, arrows for the calls A to B and B to C, and empty cells for more hosts">
<figcaption>The studio, from the video: three hosts, the services' versions placed on them, and the calls between them.</figcaption>
</figure>

The [studio](https://softwarewrighter.github.io/X_eTaL-microservices/#studio) lays a distributed application out on one view: hosts on a grid, instances of the services placed on them, the calls between them and the clients. Change anything, such as marking a host down, and X_eTaL checks the description at once; run it, and the numbers show on each instance. The description it runs is shown as X_eTaL.

## In short
{: .pos-center}

In X_eTaL, a network, or a whole distributed application, is data: checked as it is written, and simulated tick by tick, so every run is repeatable. And all of it runs in your browser.

Before the next episode, open the [Explorer](https://softwarewrighter.github.io/X_eTaL-FBP/), change a rate or a capacity, and guess when Collect finishes. Then run it.

Next time: graphics on the GPU and ray tracing, written in X_eTaL and running in your browser, and 3D models built with Forma.
