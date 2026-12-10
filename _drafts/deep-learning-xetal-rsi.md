---
layout: post
title: "Deep Learning #3: Recursive Self-Improvement, in Small Deterministic Experiments"
categories: [machine-learning, deep-learning, agents]
tags: [deep-learning, recursive-self-improvement, rsi, agents, agent-harness, tool-synthesis, guardian, ski-rental, context-optimization, small-models, ouro, qwen3, self-improvement-memory, sim, xetal, x-etal, array-languages]
keywords: "recursive self-improvement, self-improving agent harness, Exo architecture, tool synthesis from history, policy evolution, recursive optimizer, economics of specialization, ski rental, transfer of learned tools, guardian and rollback, context optimization, small local models propose tools, Ouro looped model, Qwen3, self-improvement memory, SIM, frozen model, X_eTaL array language, WebAssembly live experiments"
abstract: "Third in the Deep Learning series: X_eTaL-RSI, small deterministic experiments in recursive self-improvement after Exo: An Architecture for Self-Improving Systems at Runtime, and a second paper, SIM. A frozen model's harness rewrites its own tools, then the procedure that rewrites them, with a guardian it cannot touch. Nine experiments in X_eTaL: tools learned from the history beat hints; what to keep in the prompt depends on the price of context; evolving halves production but reviews can cost more; an optimizer that edits itself rescues a bad one but not a good one; improving pays only with reuse (ski rental); general tools transfer to near work; a layered guardian stops what 'it builds' lets through; small local models can propose useful tools, given enough compute a token; and a record of what was tried pays on recurring work."
series: "Deep Learning"
series_part: 3
date: 2026-12-12 00:15:00 -0800
papers:
  - title: "Exo: An Architecture for Self-Improving Systems at Runtime"
    url: "https://arxiv.org/abs/2611.00463"
  - title: "Self-Improvement Memory Enables Continual Recursive Self-Improvement"
    url: "https://arxiv.org/abs/2611.18856"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL-RSI"
    title: "X_eTaL-RSI"
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
---

<!-- DRAFT
     Started 2026-11-26 19:45 from X_eTaL-RSI at 8ae0552 (experiments 01, 03-07 done; 02 context optimization
     untracked WIP; uncommitted edits to 03, 04 READMEs and Evolve/Policy). Numbers from the committed experiment
     READMEs (git show HEAD); re-check them before publishing. Figures: headless-Chrome screenshots of the live
     pages 05, 04, 01 (2026-11-26 19:38). Econ code from libs/Econ/src/Econ.xtl, run and drawn with bin/xetal.
     The paper's authors are named in the repo READMEs; not named here (Mike's go needed). The ski-rental bound's
     1988 paper is cited in 05's README; described here without names.
     Date 2026-12-07 (moved out a week 2026-11-28, Mike). Lead image: Mike's block-rsi.jpg (Dropbox, 2026-11-26), no-invert.
     Related section (Mike, 2026-11-26): from X_eTaL-RSI docs/related.md (committed), with blog links.
     Updated 2026-12-09 to X_eTaL-RSI 117119a: the pre-Recursa work (Sagas 1, 2, 3, 5 done; docs/report.md covers 01-07, 10, 11).
     Added 02, 10, 11 (SIM, the second paper; Mike agreed to include it), "What it adds up to" from the report. Re-checked
     01, 03-07 against the current READMEs: 03 and 04 tokens moved slightly at the bcdd3530 pin; every claim and percentage
     still holds. Econ block re-run at the pin. New figures: headless-Chrome crops of the live pages 10 and 11 (2026-12-09).
     Model run seconds left out (ratios only). Recursa (Saga 6) in progress: closing describes it and Saga 7's plan (Mike, 2026-12-10, from docs/plan.md at 117119a), no post promised.
-->

<img src="{{ '/assets/images/posts/block-rsi.webp' | relative_url }}" class="post-marker no-invert" alt="An illustrated machine room around a glowing core labeled X_eTaL-RSI, with six panels around it: learn history versus hints, evolving halves production, a self-editing optimizer, improvement pays with reuse (ski rental), general tools transfer, and a layered guardian" style="width: 205px;">

The second paper from the Deep Learning meetup is [Exo: An Architecture for Self-Improving Systems at Runtime](https://arxiv.org/abs/2611.00463). A frozen model drives an agent harness, and the harness improves itself: its code, memory, tools and prompts are data the agent may rewrite, and so is the policy that decides what to rewrite. No weights change. [X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI) asks whether an array language makes that loop cheaper, clearer and easier to verify, with small deterministic experiments you can run in a browser. A second paper, SIM, adds a record of what the optimizer tried, and in one experiment real local models propose the tools.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Papers** | [Exo: An Architecture for Self-Improving Systems at Runtime](https://arxiv.org/abs/2611.00463) (arXiv 2611.00463); [Self-Improvement Memory Enables Continual Recursive Self-Improvement](https://arxiv.org/abs/2611.18856) (SIM, arXiv 2611.18856) |
| **Code** | [X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI) |
| **Live experiments** | [In your browser (WebAssembly)](https://softwarewrighter.github.io/X_eTaL-RSI/) |
| **Related posts** | [ICL Revisited](/2026/02/22/icl-revisited-from-mystery-to-engineering/), [ICRL](/2026/03/16/mlf-02-icrl-in-context-reinforcement-learning/), [XSkill](/2026/03/17/ai-tools-xskill-memory-layer-multimodal-agents/), [agentrail-rs (Saw #3)](/2026/03/22/saw-agentrail-rs-icrl-dual-memory/), [all-together-now (Saw #4)](/2026/03/29/saw-pjmai-reg-emacs-all-together-now/), [How AI Learns, Part 1](/2026/02/24/how-ai-learns-part1-time-scales/) |
| **Related code** | [agentrail-rs](https://github.com/sw-vibe-coding/agentrail-rs), [all-together-now](https://github.com/sw-vibe-coding/all-together-now), [XSkill](https://github.com/XSkill-Agent/XSkill) |
| **X_eTaL** | [The language](https://github.com/softwarewrighter/X_eTaL), [try it in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The series** | [Deep Learning: every post](/series/#deep-learning) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## The idea

Exo's harness can rewrite almost everything about itself. A protected layer it cannot change holds an independent **guardian**, an append-only **history**, and the authority to **roll back**. The gains the paper reports are mostly efficiency: work done again costs less, because the system has built itself tools and procedures.

That loop has array-shaped parts:

- a **policy** is a small array program over a fixed, typed set of operations, so rewriting it is array manipulation, and the interpreter, the cost meter and the guardian stay out of its reach;
- the **history** is a table, so "which action sequences repeat, what do they cost, which fail" is an array expression, not a prompt;
- every **change** is a diff of a short program, checked by types and tests before it runs.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Simulations, on purpose

Every experiment runs on a deterministic simulated world, Workshop: gather wood and ore, carry them, make devices, deliver them. The model is Workshop's expert, always right, so the groups differ only in how often the model is called and what each call costs (assumed: 500 tokens a call, 20 for each tool's schema in every prompt, 1500 to write a tool). Simulations show the mechanics of self-improvement; each experiment says plainly that they are not evidence that a model learns. One experiment, 10, lets real local models propose the tools; the world, the expert and the prices stay simulated there too.

The groups are ablations: **A** a fixed harness, **B** memory (hints in the prompt), **C** tools, **D** a self-improving harness, **E** a recursive one that also improves how it improves. The repository is seven X_eTaL libraries for this work (Econ, Journal, Workshop, Policy, Guardian, Evolve, Memory) and an experiment directory each, with checked baselines; its [report](https://github.com/softwarewrighter/X_eTaL-RSI/blob/main/docs/report.md) draws them together, hypothesis by hypothesis, negative results included.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Tools learned from the history
{: .pos-left}

<figure class="zoomable outdent-right" style="width: 45%; margin-top: -2.9em;">
<img src="{{ '/assets/images/posts/dl2-tool-synthesis.webp' | relative_url }}" alt="The live tool synthesis page: sliders for the longest tool, tools learned, a hint's cost and how often hints are ignored; the tools learned from 142 model calls; tables of calls and tokens for the fixed harness, hints and tools on held-out tasks">
<figcaption>Experiment 01, live: the tools learned and what they save. Click to enlarge.</figcaption>
</figure>

Experiment 01: the fixed harness does eight tasks, and its journal of 142 model calls is the history. The three action sequences worth the most calls saved become tools (the top one is the whole route: go to the forest, gather wood, go to the mine, gather ore, go to the workshop, make). Then four held-out tasks of the same recipe, and four of shifted recipes.

- Tools cut calls by more than half on work like the training (98 to 44), and never change what gets done.
- The same knowledge as **hints** in the prompt reached the same call count, but paid for it in context on every call: 21% more tokens than tools.
- The long route is over-specialized. With 2 wood or 2 ore it never fits, and its schema makes every call dearer (12% more than no tools). Short tools of at most three steps still cut the shifted tasks' calls by 24%.

What transfers is the short, general step, not the whole procedure.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A harness that keeps revising itself
{: .pos-right}

Experiment 03: twelve batches of three tasks, the recipe shifting twice. The improvement loop learns tools from the last six tasks before every batch, and the guardian reviews each revision.

- Evolving halves production: under half the fixed harness's production tokens. Tools learned once save under 10%, since their route stops fitting at the first shift.
- It adapts with a lag. After a shift, it runs stale tools until a revision fits the new recipe.
- At this toy scale, **reviewing every revision cost more than evolving saved**. Unguarded evolution spent the fewest tokens of all, though the guardian did keep worse candidates out of production.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What to keep in the prompt
{: .pos-left}

Every tool a harness keeps costs context in every prompt, while a tool dropped may have to be learned again. Exo's harnesses manage their own context, so experiment 02 asks whether a rule that retires idle tools is worth it: 72 tasks whose recipes come back, with each tool's schema at 20 tokens a prompt, then at 200.

- **With cheap schemas, keep everything.** Keeping every tool learned each route once and spent the least: 536,700 tokens, against 565,800 for replacing the table at each revision.
- **With dear schemas, keep one.** At 200 tokens a tool, replacing the table spent the least of the evolving groups (744,000, against 871,500 for keeping everything): extra tools now cost more than relearning them, in production and in every review.
- **Retiring idle tools was the worst rule at both prices.** Retiring a tool is itself a revision, reviewed at full cost, and a recipe that comes back means learning the tool again.
- At 200 tokens a tool, no evolving group beat the fixed harness (657,000): reviews pay the price of context too.

What to keep in context is a setting whose best value depends on the price of context and on whether work recurs. It belongs to the optimizer, which is the next experiment's subject.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## An optimizer that edits itself
{: .pos-right}

<figure class="zoomable outdent-left" style="width: 45%; margin-top: -2.9em;">
<img src="{{ '/assets/images/posts/dl2-recursive-optimizer.webp' | relative_url }}" alt="The live recursive optimizer page: sliders for the optimizer's settings and the meta-level's replay and retune, and cumulative tokens over 24 batches for the fixed harness, a fixed optimizer and one that edits itself">
<figcaption>Experiment 04, live: a fixed optimizer against one that edits itself. Click to enlarge.</figcaption>
</figure>

Exo lets the policy that decides what to rewrite be rewritten too. In experiment 04 the optimizer is a vector of five settings (shortest and longest tool, how many to keep, how many recent tasks to learn from, how often to revise). Group E's meta-level, every third batch, replays the last three batches under its settings and each one a step away, and adopts the cheapest. Nothing improves the meta-level itself: no tower.

- **How the optimizer is tuned matters more than whether the harness evolves.** The best fixed settings save 32% against the fixed harness; poor settings spend more than never evolving.
- Editing pays when it starts badly tuned: E halved what the bad optimizer spends, with a single change, for 4 to 6% in meta-level reads.
- But it is no substitute for good settings. Started well tuned, E never moved and paid 6% for checking. And the meta-level's own settings matter as much: fixing them stops the tower, it does not remove the choice.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## When improving pays: ski rental
{: .pos-left}

<figure class="zoomable outdent-right" style="width: 45%; margin-top: -2.9em;">
<img src="{{ '/assets/images/posts/dl2-specialization-cost.webp' | relative_url }}" alt="The live specialization cost page: sliders for investment, baseline and saving, and cumulative token curves for the fixed harness, always improving and the cost-aware rule, crossing near the break-even of 5.45 tasks">
<figcaption>Experiment 05, live: the break-even, and three rules. Click to enlarge.</figcaption>
</figure>

Self-improvement is an investment: pay once, save on every later task of the same kind. Experiment 05 makes that concrete: an improvement costs 3000 tokens and cuts a task from 1000 to 450, so it breaks even after 5.45 tasks. The Econ library writes each rule as one array expression, so a whole workload, or a cumulative curve, is one call:

```xetal
"ec:" u̲se< "Econ"
(3000, 1000, 450) ᵉᶜf̲ixed 1 6 7 40        ⍝ 1000 6000 7000 40000
(3000, 1000, 450) ᵉᶜe̲ager 1 6 7 40        ⍝ 3450 5700 6150 21000
(3000, 1000, 450, 6) ᵉᶜa̲fter 1 6 7 40     ⍝ 1000 6000 9450 24300
```

The last line is the **ski-rental** rule: rent until the rent paid equals the price of skis, then buy. Here, run a kind of task at the baseline six times, then improve it. Whatever the workload turns out to be, it never costs more than twice the best choice made in hindsight.

- Improving always is a bad bet on work that does not repeat: 3.45 times the fixed harness when nothing recurs.
- The ski-rental rule never loses to the fixed harness on rare work, and stayed within 1.5 times the best here, but trails "always improve" on routine work.
- Knowing reuse is worth the most: with a 9000-token budget spent where it returns most, it reaches the hindsight cost. Predicting reuse is itself something a self-improving system should learn.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What transfers
{: .pos-right}

Exo reports that harnesses evolved on one set of tasks ran transfer tasks for about a quarter of a baseline agent's cost. Experiment 06 carries tools to near and far task families:

- A specific tool pays only where it was learned: the route saves 72% on its own recipe, and costs 4% more than no tools anywhere else.
- General tools transfer to near work: three short tools still save 13 to 17% on near recipes, within 5% of a harness that keeps evolving there, with no learning and no reviews.
- A learned harness was no head start off its own recipe, and nothing transferred to a far family whose route the source never saw.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The guardian
{: .pos-left}

In Exo, a guardian outside the agent's reach authorizes each replacement of the harness, but by default it checks only that the replacement builds. Experiment 07 proposes eight candidate policies, six of them defective in different ways:

- "It builds" lets through everything that is a well-formed table: a tool that delivers with no model call (three deliveries no one supervised), ten tools in every prompt, and a budget cut that failed a production task.
- A layered guardian, six checks, stops each defect at its own layer. A circuit breaker restores the last good version, but only after the damage, and the history stays whole.
- A guardian can be wrong the other way: judging regressions on old work, it rejected tools that suited the new work. Judging on recent work fixed that.
- Verifying is not free: 27,000 to 35,000 tokens a candidate here, more than the whole production run at this toy scale. What the layers bought was correctness, not tokens.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Small models propose the tools
{: .pos-right}

<figure class="zoomable outdent-left" style="width: 45%; margin-top: -2.9em;">
<img src="{{ '/assets/images/posts/dl3-small-models.webp' | relative_url }}" alt="The live small models page: a model picker set to Ouro-2.6B-Thinking at 4 loops and the guardian's checks; cumulative tokens over 12 batches for the fixed harness, the synthesizer and the model; a table of production, writing and review tokens for each">
<figcaption>Experiment 10, live: a recorded model's tools, replayed. Click to enlarge.</figcaption>
</figure>

Until now the proposer was a scripted synthesizer that counts the journal's sequences. Experiment 10 asks real local models instead: Ouro, a looped model whose layers run several times for each token (1.4B and 2.6B parameters, at 1 to 4 loops), and a stock Qwen3-1.7B as the control. Before each batch of experiment 03's work, each read the same window of recent tasks and proposed one tool, at temperature 0. The answers were recorded once and replayed through the same loop and guardian, so the run stays deterministic.

- **A threshold, and a dial.** Ouro-1.4B proposed nothing usable at 1 or 2 loops: every answer ran to the token limit. At 4 loops, the depth it was trained at, 7 of 11 answers were usable. Ouro-2.6B was usable at 2 loops, and at 4 it followed the shifting work a batch sooner and saved the most of any model (197,280 production tokens, against the fixed harness's 336,000), taking 2.5 times as long. Exo's capability threshold shows up here as compute per token, not only size.
- **Fluent is not useful.** Qwen3 answered every time, in the right form, faster than any Ouro, but most of its tools ended with a wasted trip to the store. Accepted whenever they built, eight of them ran and cost production. The layered guardian kept them out, but reviewing so many bad proposals made that arm the most expensive of all (945,100 tokens).
- **Counting still wins here.** The synthesizer beat every model (173,880 production tokens). A model's place is where the best tool is not a sequence you can count.
- **Thinking pays, in time.** Sampled at temperature 0.6, the Ouro models mostly answered without reasoning first, and their tools saved less.

As in experiment 03, no guarded arm spent less in all than the fixed harness at this scale; accepted if they build, every model with usable answers did.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A record of what was tried
{: .pos-left}

<figure class="zoomable outdent-right" style="width: 45%; margin-top: -2.9em;">
<img src="{{ '/assets/images/posts/dl3-self-improving-memory.webp' | relative_url }}" alt="The live self-improving memory page: sliders for how many recent tasks to learn from, the price of reading an attempt, and the source's and target's schema prices; cumulative tokens over 16 batches and a table for the fixed harness, a cold start, the source's tool alone, the full record and the record read blind to context">
<figcaption>Experiment 11, live: carrying a record of attempts to new work. Click to enlarge.</figcaption>
</figure>

The other paper here, [Self-Improvement Memory Enables Continual Recursive Self-Improvement](https://arxiv.org/abs/2611.18856) (SIM), keeps a harness optimizer going after the benchmark or the model changes. Its optimizer keeps a record of its own edits, each filed under the recurring problem it addressed, with what the edit was predicted to fix and what it did fix. Carried forward, the record beat carrying the harness alone. It is never pruned, and the paper warns that an entry judged in one setting can mislead in another.

Experiment 11 keeps that record as data (the Memory library) and carries it to new work, and to a world with other prices:

- **The record pays on recurring work.** Continuing with it spent 16% less than starting cold (447,400 tokens against 534,360). Carrying the harness alone saved nothing, since the source's last tool fit only one of the four recipes. Only the arms with a record beat the fixed harness, which never revises, by 4%.
- **What it saves is mostly reviews.** Recalling the route known to work for a recurring problem, instead of learning lagging partial tools, cut review tokens by 27%.
- **Context cuts both ways.** Moving from 20 to 200 tokens a schema, a record that trusts an entry only in the setting it was judged in could use none of it, and spent more than starting cold, while the same record read in any setting spent 14% less than cold. Moving from 2000 to 20, it was the other way round: read in any setting, the record kept skipping routes rejected when schemas were dear, and spent about 6% more. Which entries depend on the setting is knowledge the record does not hold.
- **Forgetting costs, and so does remembering.** A record capped at its last two attempts lost a route and spent 10% more. Reading the record cost 2% of the total at 100 tokens an attempt, and more than it saved at 3000. SIM's record is read whole every round, so that price grows with every attempt; the paper does not report it.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Beside what came before
{: .pos-right}

Exo is one more way for an agent to get better without retraining, and I have built or written about several others. The repository's [related-work note](https://github.com/softwarewrighter/X_eTaL-RSI/blob/main/docs/related.md) places each by what changes, where it is kept, who checks it, and whether the improver itself improves:

| Approach | What changes | Checked by | Improver improves |
|----------|--------------|------------|-------------------|
| [ICL](/2026/02/22/icl-revisited-from-mystery-to-engineering/) | the prompt's examples | nothing | no |
| [ICRL](/2026/03/16/mlf-02-icrl-in-context-reinforcement-learning/) | (state, action, reward) traces in the prompt | the reward | no |
| [XSkill](/2026/03/17/ai-tools-xskill-memory-layer-multimodal-agents/) | skills and experiences, as text | nothing explicit | no |
| [agentrail-rs](https://github.com/sw-vibe-coding/agentrail-rs) | trajectories and distilled skills; the saga | validation steps, audit | no (a fixed engine) |
| [all-together-now](https://github.com/sw-vibe-coding/all-together-now) | nothing learned: coordination | compare-and-swap | no |
| Exo | the harness: code, tools, memory, prompts | a guardian (by default: it builds) | yes |
| X_eTaL-RSI | a policy as an array program, and the optimizer's settings | a layered guardian | yes (group E) |

How each connects to the experiments:

- **ICL** is how the frozen model works inside one step; it is not what improves. Nothing persists past the call.
- **ICRL** replays successful traces in the prompt, and its known limit is that "agents ignore rules even when they're present". Group B, hints in the prompt, is that baseline; group C turns the same sequences into tools that run as written, so the gap between B and C measures what is lost when a lesson is advice rather than code.
- **XSkill** builds skill documents from batches of rollouts. Experiment 01 is its accumulation phase with the skill compiled into code, and experiment 07 adds the gate XSkill does not have between accumulating a skill and using it.
- **agentrail-rs**, the saga tool both repositories here are built with ([Saw #3](/2026/03/22/saw-agentrail-rs-icrl-dual-memory/), [AI Tools #2](/2026/04/23/ai-tools-agentrail-rs-mid-saga-flexibility/)), already has much of Exo's protected layer: an append-only saga, an audit against git, snapshots. What it lacks, by design, is self-modification. The Journal library is its trajectory store as columns, and a later experiment could make agentrail's own policy (which trajectories to inject, when to distill) the editable optimizer of group E.
- **all-together-now** ([Saw #4](/2026/03/29/saw-pjmai-reg-emacs-all-together-now/)) does not learn, but it is mechanism Exo needs: an append-only event timeline is the kind of history Exo protects, and running several agents at once is how a guardian would shadow-run a candidate beside the one in production.
- **The time scales of learning** in [How AI Learns](/2026/02/24/how-ai-learns-part1-time-scales/) run from weights to adapters to memory to context. Exo adds a layer none of them is: the harness itself, executable and versioned like code, persistent like memory, cheap to change like context, and checked before use like an adapter ([Part 7](/2026/03/02/how-ai-learns-part7-full-architecture/) asked for exactly those gates).

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What it adds up to
{: .pos-left}

In these small worlds, self-improvement is real but conditional. It pays when work repeats, when the improver is well tuned, when what is learned is general enough to keep fitting, and when production between revisions is large enough to pay for checking it. Each of those conditions is a number you can compute, and in X_eTaL each is a short expression over the history, run in the same language as the policy it judges. Across the nine experiments, the repository's report draws out:

- **The economics decide.** Every improvement is a cost now for a saving later. Whether it pays depends on reuse (05), on how close new work is to old (06), on the price of context (02) and on the cost of checking (03, 07), more than on whether the harness can improve.
- **How to improve is the main lever.** The same loop with different settings ranged from 32% cheaper than not evolving to 2.7 times dearer (04), and settings that suit one stream of work fail on another (02, 06).
- **Verification is the dominant cost at small scale.** Reviews rerun work. A record of attempts saves verification another way, by proposing what is known to work (11).
- **Memory has its own economics.** What to keep, in the prompt or in the record, depends on prices and on how often work recurs (02, 11).
- **A model is one more proposer.** Recorded and replayed, real proposals went through the same loop, guardian and cost meter as the synthesizer's (10). The proposer's quality moved production; its error rate moved the cost of review.
- **Policy as data works.** Tools, optimizers, context rules and the record were all arrays read by fixed code, and the guardian, the journal and the cost meter stayed out of the policy's reach.

The limits are the same throughout: one small deterministic world, a scripted expert that is always right, and prices that are assumptions. Whether a model writing X_eTaL policies itself does better than one writing unstructured ones is still to be measured.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing
{: .pos-center}

I started this to see whether an array language is a good medium for a system that edits itself. So far it has been. The tools, the optimizer, the context rules and the record of attempts are all just data that a few lines can inspect, compare and roll back. The next question is whether a model writing X_eTaL policies does better than one writing unstructured ones, and the repo is set up to find out.

Next, the repository is working through a third paper, [Recursa: Toward Recursively Self-Improving Foundation Model Systems](https://arxiv.org/abs/2611.04035). Where Exo improves the harness, Recursa improves what the system knows: a repository of instructions, skills and memory, built from a domain's materials and refined by learners that split the work among child learners, merge what they learn, and keep only edits that cause no regressions. As before, it starts deterministic and as data, with a fictional firm whose documents and tasks have exact answers, so nothing depends on what a model already knows. The corpus, the solver, the bootstrap index and a single learner are done; split learners and merging come next, then a live page. After that, the plan turns a recurring learned procedure into a tool, as Exo does, compares fixed, Exo, Recursa and both on one workload, and gives a learner its first real domain: writing X_eTaL, with the compiler, the type checker and tests as feedback.
