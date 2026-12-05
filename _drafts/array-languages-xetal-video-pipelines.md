---
layout: post
title: "Array Languages #30: Pipelines and Function Composition in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, pipelines, function-composition, compose, trains, atop, fork, hook, tacit-programming, currying, partial-application, valence, combinators, macros, explorer, video, teaching]
keywords: "X_eTaL pipelines, function composition, compose, trains, atop, fork, hook, identity, left and right, tacit programming, point-free, APL valence, niladic monadic dyadic ambivalent, one argument always, currying, partial application, inferred types, bad-train error, symbol-needs-left error, mean as a fork, spread as a fork, palindrome check, combinator birds, cardinal, warbler, thrush, psi, expression explorer tree view, xetal expand, Combinators library, array languages video series"
abstract: "Thirtieth in the Array Languages series: episode 10 of the video series that teaches array programming with X_eTaL, about pipelines and function composition. Where APL functions are niladic, monadic or dyadic, every X_eTaL function takes one argument, so two arguments are taken one at a time. A line of array code is already a pipeline, running right to left. Compose joins two functions into one; in square brackets, two functions make an atop and three make a fork, with hooks from identity, left and right. The Combinators library names the same shapes after birds, and covers shapes no train can. The explorer draws a fork as a tree, and expand shows the lambda a composition macro writes. Every example as X_eTaL draws it, and run."
series: "Array Languages"
series_part: 30
date: 2026-12-05 12:00:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-05), Mike asked: "start next al video draft based on today's work in X_eTaL-videos" / "check again, -video repo agent wip".
Source: X_eTaL-video lessons/al-10-pipelines (c659768, 2026-12-05 11:30, narrated and rendered; pin dec771ee); every example run and rendered with X_eTaL-video's pinned bin/xetal on 2026-12-05, including xetal type, lint (--explain, --fix, allow) and expand. Mike: "check for new slides/narration": added the arguments section (valence, one argument, curry flows), compose's type, an atop between two values, the Combinators birds, and the wider episode 11 preview.
TODO before publishing: video_url and video_title (from out/al-10-pipelines-youtube when uploaded), the Video row of the links box, re-check against the final narration; date (12/05 noon is a guess, set to the upload day). -->

<img src="{{ '/assets/images/posts/block-train-fork.webp' | relative_url }}" class="post-marker no-invert" alt="A glowing three-car train on a track that forks ahead" style="width: 205px;">

Episode 10 of my video series on array programming is about joining functions together. Last time, functions were values: we passed them, stored them and returned them. This time, one function is made from others: by a pipeline, by `c̲ompose`{:.language-xetal}, and by trains, functions written side by side in square brackets. It starts with how a function takes its arguments, since that is what makes composing them simple.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the episode 10 video |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video) |
| **Related posts** | [Functions as Values](/2026/12/04/array-languages-xetal-video-functions/), [Bindings, Values and Immutability](/2026/12/03/array-languages-xetal-video-bindings/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## How a function takes its arguments

In APL, a function is *niladic*, *monadic* or *dyadic*. Niladic takes no argument; monadic takes one, on its right; dyadic takes two, one on each side. A function that can be used both ways is *ambivalent*: APL's minus negates with one argument (`-5`) and subtracts with two (`10-3`).

In X_eTaL, every function takes exactly one argument. Negate has its own name, and minus alone, with nothing on its left, is refused before the program runs. A function with nothing to take takes the unit value, `@`, and its inferred type shows it, unit to a number:

```xetal
n̲eg 5                                              ⍝ -5
− 5
```

```
error[symbol-needs-left]: a symbol function needs a left argument
    (to negate use n_eg; for a partial application use a lambda)
```

```xetal
ᵘa̲nswer ← { @ → 42 }
```

```
u:a_nswer : Num a => Unit -> a
```

So two arguments are two steps. Power has a socket for each, and takes its left argument first. What comes out is a smaller function with one socket left, and given 10, it gives 1024. A quoted symbol works the same way: minus takes 10 and waits for the right side. That is partial application, and given 3, it gives 7.

```xetal
ᵘp̲ow ← { b e → b ^ e }                             ⍝ u:p_ow : Num a => a -> a -> a
2 ᵘp̲ow 10                                          ⍝ 1024
ᵘt̲enMinus ← (̲'−)̲ 10                                ⍝ u:t_enMinus : Int -> Int
ᵘt̲enMinus 3                                        ⍝ 7
```

## A line is a pipeline

A line of array code is already a pipeline. It runs from right to left: here the list times itself squares every item, then plus reduce sums them. The sum of squares is 52. The same pipeline can name each step on its own line, and both give the same answer. Put it in a lambda and name it, and it is a function, ready for any list:

```xetal
v ← 3 1 4 1 5
'+ r̲/ v × v                                        ⍝ 52
sq ← v × v
'+ r̲/ sq                                           ⍝ 52
ᵘs̲umSq ← { '+ r̲/ ⍵ × ⍵ }
ᵘs̲umSq 3 1 4 1 5                                   ⍝ 52
```

## Compose, and atop trains

`c̲ompose`{:.language-xetal} takes two functions and makes one. The nearer one applies first: absolute value, then negate; reverse, then first, which gives the last item.

```xetal
'n̲eg 'a̲bs c̲ompose -5                               ⍝ -5
'f̲irst 'r̲ev c̲ompose 1 2 3                          ⍝ 3
```

Compose takes its arguments one at a time too. It has three sockets: given absolute value, it waits for a second function; given negate, it is a function of one value; given -5, it gives the answer. Its type says the same:

```
(Any a, Any b, Any c) => (a -> b) -> (b -> c) -> a -> c
```

In square brackets, functions make a train. Two of them make an *atop*: the right one applies first, then the left one, on top. It is compose, written shorter. A train is a function, so it can be bound to a name and called, or quoted and passed to `e̲ach`{:.language-xetal}. For three steps, put a train inside a train: reverse, then absolute value, then negate.

```xetal
[n̲eg a̲bs] -5 7                                     ⍝ -5 -7
[f̲irst r̲ev] 1 2 3                                  ⍝ 3
ᵘl̲ast ← [f̲irst r̲ev]
ᵘl̲ast 1 2 3                                        ⍝ 3
'[n̲eg a̲bs] e̲ach -1 2 -3                            ⍝ -1 -2 -3
[[n̲eg a̲bs] r̲ev] 1 -2 3                             ⍝ -3 -2 -1
```

Between two values, an atop works too. The right function takes both of them, and the left one applies to its result: negate the difference, or the tally of the joined list.

```xetal
3 [n̲eg −] 5                                        ⍝ 2
1 2 3 [t̲ally c̲at] 4 5                              ⍝ 5
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Forks

Three functions make a *fork*. The outer two each apply to the argument, and the middle one joins their results. The sum, divided by the tally, is the mean; the largest minus the smallest is the spread:

```xetal
ᵘm̲ean ← ['+ r̲/ ÷ t̲ally]
ᵘm̲ean 1 2 3 4                                      ⍝ 2.5
['m̲ax r̲/ − 'm̲in r̲/] 3 1 4 1 5                      ⍝ 4
```

Between two values, each outer function takes both of them. Here, the sum times the difference: (1 + 3) × (1 − 3) and (2 + 4) × (2 − 4):

```xetal
1 2 [+ × −] 3 4                                    ⍝ -8 -12
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Hooks: identity, left and right

`i̲d`{:.language-xetal} gives back its argument unchanged, so on the left of a fork it keeps the original. A word matched against its reverse tells whether it is a palindrome ("level" is the same both ways), and a list joined to its reverse mirrors it. Between two values, `l̲eft`{:.language-xetal} and `r̲ight`{:.language-xetal} each pick one side:

```xetal
[i̲d m̲atch r̲ev] "level"                             ⍝ 1
[i̲d c̲at r̲ev] 1 2 3                                 ⍝ 1 2 3 3 2 1
3 [l̲eft − r̲ight] 4                                 ⍝ -1
```

A train holds functions only. A number in it is refused before the program runs; wrap the comparison in a lambda, and it works:

```xetal
[2 = r̲ange] 3
```

```
error[bad-train]: a train holds functions only
```

```xetal
[{ 2 = ⍵ } r̲ange] 3                                ⍝ 0 1 0
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The same shapes, as birds

A library of combinators names these shapes after birds, following Raymond Smullyan's *To Mock a Mockingbird*. Load it with a short prefix, `c:`. The cardinal, `ᶜC̲`{:.language-xetal}, swaps the two arguments, as the built-in `s̲wap`{:.language-xetal} does. The warbler, `ᶜW̲`{:.language-xetal}, gives one value to both sides, as a fork with identity on each side does. The thrush, `ᶜT̲`{:.language-xetal}, puts the value first and the function after it:

```xetal
"c:" u̲se< "Combinators"
10 '− ᶜC̲ 3                                         ⍝ -7
10 '− s̲wap 3                                       ⍝ -7
'× ᶜW̲ 4                                            ⍝ 16
[i̲d × i̲d] 4                                        ⍝ 16
3 ᶜT̲ 'n̲eg                                          ⍝ -3
```

Some shapes have no train. `ᶜP̲si`{:.language-xetal} applies one function to both sides, then joins the results; here two words are compared by their tally. Trains cover the common shapes, and the library covers the rest. Its birds are functions, so they can be passed as values.

```xetal
"hello" 't̲ally '= ᶜP̲si "world"                     ⍝ 1
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Seeing inside

The expression explorer runs a line and keeps the value of every part. Run `xetal explore` on the mean, press Ctrl-T, and its tree draws the fork by its shape: divide on top, with sum and tally under it:

```xetal
ᵘm̲ean ← ['+ r̲/ ÷ t̲ally]
ᵘm̲ean 2 4 9 1                                      ⍝ 4.0
```

```
ᵘm̲ean ←      4.0             Float
└─ ÷ (fork)  4.0             Float
   ├─ '+ r̲/  16              Int
   └─ t̲ally  4               Int
ᵘm̲ean        4.0             Float
└─ 2 4 9 1   Int 4: 2 4 9 1  Int
```

A macro can compose too. The Combinators library has one, `ᶜB̲<`{:.language-xetal}, which writes the lambda before the program runs:

```xetal
"c:" u̲se< "Combinators"
ᵘs̲umTo ← "'+ r_/" ᶜB̲< "r_ange"
ᵘs̲umTo 4                                           ⍝ 10
```

`xetal expand` shows the code it wrote:

```xetal
ᵘs̲umTo ← ({ '+ r̲/ r̲ange ⍵ })
```

The explorer and expand both appear in [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/), and the series comes back to them in a later episode.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short, and next time

- A line is a pipeline, running right to left.
- `c̲ompose`{:.language-xetal} joins two functions into one.
- In square brackets, two functions make an atop, and three make a fork, the middle one joining the results.
- `i̲d`{:.language-xetal}, `l̲eft`{:.language-xetal} and `r̲ight`{:.language-xetal} make hooks; a train holds functions only.

The next episode is about checking a program: types and lints. This one ends with a preview. `xetal type` infers the type of the mean, and a type error is found before the program runs:

```
$ xetal type mean.xtl
u:m_ean : Int -> Float
```

```xetal
ᵘh̲alf ← { ⍵ ÷ 2 }
ᵘh̲alf "ten"
```

```
error[type-mismatch]: expected a number, found Char
```

A lint finds a simpler way to write a lambda. Every lint explains itself, and many can fix the code for you:

```xetal
'{ x → n̲eg x } e̲ach 1 2 3
```

```
$ xetal lint lam.xtl
warning[redundant-lambda]: this lambda only passes its arguments to `n_eg`: write `'n_eg`
$ xetal lint --explain redundant-lambda
redundant-lambda (complexity, warn by default)
$ xetal lint --fix lam.xtl
fixed 1 finding(s) in lam.xtl
```

```xetal
'n̲eg e̲ach 1 2 3
```

And a comment allows one where it is meant, here a global that changes:

```xetal
⍝ lint: allow global-mutable
n! ← 0
```

Before then, try the episode's exercise in [X_eTaL in your browser](https://softwarewrighter.github.io/X_eTaL/): write a fork of your own, then write it again as a lambda.
