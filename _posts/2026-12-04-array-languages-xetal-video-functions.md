---
layout: post
title: "Array Languages #29: Functions as Values in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, functions, higher-order-functions, first-class-functions, lambdas, currying, partial-application, reduce, scan, each, power, table, inner, video, teaching]
keywords: "X_eTaL functions as values, first-class functions, higher-order functions, quote to pass a function, apply or pass, variable holding a function, applying a value with parentheses and underscore, adjacent-values error, bad-quote error, reduce with plus times max min, scan running sums, each with a lambda, power repeats a function, table and inner, dot product, a function that takes a function, a function that returns a function, currying, partial application, unit value, array languages video series"
abstract: "Twenty-ninth in the Array Languages series: episode 9 of the video series that teaches array programming with X_eTaL, about functions as values. A function next to a value applies; with a quote in front it is passed. A name can hold a function, and a plain variable holds one as a value, applied with parentheses and an underscore. One reduce takes many functions, and so do scan, each, power, table and inner. Your own functions can take functions and return them. Every function takes one argument: currying, partial application, and the unit value for a function with none. Every example as X_eTaL draws it, and run."
series: "Array Languages"
series_part: 29
date: 2026-12-04 00:30:00 -0800
video_url: "https://www.youtube.com/watch?v=YuRpdA3Vl_I"
video_title: "Functions as Values in X_eTaL: Pass, Store, Return, Curry: Array Languages #9"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<img src="{{ '/assets/images/posts/block-functions-as-values.webp' | relative_url }}" class="post-marker no-invert" alt="Glowing orbs in a starry nebula, joined by threads of light" style="width: 205px;">

Episode 9 of my video series on array programming is about functions as values. In many languages, a function is something you call: you give it arguments and get a result. In X_eTaL, a function is also a value. It can be passed to another function, held by a name, returned from a function, and given only part of what it needs.

Episode 8 ended with a preview: a quote in front of a function passes it. This episode is about what that makes possible.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Functions as Values in X_eTaL: Pass, Store, Return, Curry: Array Languages #9](https://www.youtube.com/watch?v=YuRpdA3Vl_I)<br>[![Video](https://img.youtube.com/vi/YuRpdA3Vl_I/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=YuRpdA3Vl_I) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video) |
| **Related posts** | [Bindings, Values and Immutability](/2026/12/03/array-languages-xetal-video-bindings/), [Reading and Writing X_eTaL](/2026/11/29/array-languages-xetal-video-syntax/), [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Call it, or pass it

Write a function next to a value, and it applies. Put a quote in front, and you pass the function itself, here to `e̲ach`{:.language-xetal}, which applies it to every item:

```xetal
n̲eg 5                                              ⍝ -5
'n̲eg e̲ach 1 2 3                                    ⍝ -1 -2 -3
```

## A name can hold a function

Like any value, a function can be bound to a name. Here `ᵘf̲lip`{:.language-xetal} names the built-in reverse, and our own square is a function too, bound the same way:

```xetal
ᵘf̲lip ← r̲ev
ᵘf̲lip 1 2 3                                        ⍝ 3 2 1
ᵘs̲quare ← { ⍵ × ⍵ }
ᵘs̲quare 1 2 3                                      ⍝ 1 4 9
```

A plain name, with no underline, can hold a function too. But a plain name is a value, not a function, so writing it next to a list is refused before the program runs:

```xetal
f ← 'r̲ev
f 1 2 3
```

```
error[adjacent-values]: two values side by side
    (only literals of one kind form strands: numbers, or strings)
```

To apply it, wrap it in parentheses and add an underscore, typed `(f)_`. Drawn, the parentheses are underlined, like the first letter of a function's name. Around reverse itself it works the same way, though that is just a longer way to write reverse:

```xetal
f                                                  ⍝ <function>
(̲f)̲ 1 2 3                                          ⍝ 3 2 1
(̲r̲ev)̲ 1 2 3                                        ⍝ 3 2 1
```

And since a plain name is already a value, it is passed with no quote. A quote in front of it is refused:

```xetal
g ← n̲eg
g e̲ach 1 2 3                                       ⍝ -1 -2 -3
```

```
error[bad-quote]: only functions can be quoted; a variable is already a value
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## One reduce, many functions

Reduce doesn't need to know which operation you want: you pass it in. Plus gives the sum, times the product, max the largest and min the smallest. The same reduce, four functions. Scan is a reduce that keeps every step: with plus, the running sums; with max, the largest so far.

```xetal
v ← 3 1 4 1 5
'+ r̲/ v                                            ⍝ 14
'× r̲/ v                                            ⍝ 60
'm̲ax r̲/ v                                          ⍝ 5
'm̲in r̲/ v                                          ⍝ 1
'+ s̲\ v                                            ⍝ 3 4 8 9 14
'm̲ax s̲\ v                                          ⍝ 3 3 4 4 5
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Each, power, table and inner

`e̲ach`{:.language-xetal} takes a function of your own, like square, or a lambda, an unnamed function in braces, with its quote. `p̲ower`{:.language-xetal} applies a function a given number of times: square three times over turns 2 into 256. `t̲able`{:.language-xetal} applies a function to every pair, so plus builds an addition table, and `i̲nner`{:.language-xetal} takes two functions: plus and times together give the dot product.

```xetal
'ᵘs̲quare e̲ach 1 2 3                                ⍝ 1 4 9
'{ ⍵ + 10 } e̲ach 1 2 3                             ⍝ 11 12 13
3 'ᵘs̲quare p̲ower 2                                 ⍝ 256
1 2 3 '+ t̲able 10 20                               ⍝ 11 21
                                                   ⍝ 12 22
                                                   ⍝ 13 23
1 2 3 '+ '× i̲nner 4 5 6                            ⍝ 32
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Your own functions that take functions

Your own functions can take functions too. `ᵘt̲wice`{:.language-xetal} takes a function and applies it two times; pass it double, and 5 becomes 20. Inside, the passed function is just a name, `f̲`{:.language-xetal}, underlined because it is a function, and used like any other:

```xetal
ᵘt̲wice ← { f̲ x → f̲ f̲ x }
ᵘd̲ouble ← { 2 × ⍵ }
'ᵘd̲ouble ᵘt̲wice 5                                  ⍝ 20
```

This one applies a function to two values and returns a pair. Pass it tally and two strings, and you get two counts; pass it reverse, and you get both reversed:

```xetal
ᵘb̲oth ← { (f̲, a, b) → (f̲ a, f̲ b) }
ᵘb̲oth ('t̲ally, "hello", "hi")                      ⍝ (5, 2)
ᵘb̲oth ('r̲ev, "hello", "hi")                        ⍝ (olleh, ih)
```

But inside, the passed function has one type. So a string and a list of numbers together are refused:

```xetal
ᵘb̲oth ('t̲ally, "hello", 1 2 3)
```

```
error[type-mismatch]: expected Char, found a number
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A function that returns a function

A function can also return a function. `ᵘa̲dder`{:.language-xetal} takes a number and gives back a lambda that adds it. `ᵘa̲dd5`{:.language-xetal} is made by it, and then used like any function:

```xetal
ᵘa̲dder ← { n → { ⍵ + n } }
ᵘa̲dd5 ← ᵘa̲dder 5
ᵘa̲dd5 1 2 3                                        ⍝ 6 7 8
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## One argument at a time

Every function in X_eTaL is built of one-argument functions. A call takes at most one argument on the left of the function and exactly one on its right, and a function of two arguments takes the left one and returns a function that takes the right one. That is called currying, and it makes giving only the left one useful. Two to the power is power, with 2 given:

```xetal
ᵘp̲ow ← { b e → b ^ e }
2 ᵘp̲ow 10                                          ⍝ 1024
ᵘt̲woTo ← ᵘp̲ow 2
ᵘt̲woTo 10                                          ⍝ 1024
(̲ᵘp̲ow 2 10)̲ 3                                      ⍝ 8 1000
```

Both arguments can't go on the right: values side by side are one array, so `ᵘp̲ow 2 10`{:.language-xetal} gives power one argument, the base `2 10`, and the result is a function waiting for the exponent.

A symbol like minus needs both sides. Quote it, give it one side with the same parentheses and underscore, and it becomes a function: ten minus, applied to 3, is 7, and times two, passed to each, doubles every item. That is partial application:

```xetal
ᵘt̲enMinus ← (̲'−)̲ 10
ᵘt̲enMinus 3                                        ⍝ 7
((̲'×)̲ 2) e̲ach 1 2 3                                ⍝ 2 4 6
```

A function with no argument still takes one: the unit value, written `@`. The name alone is the function, a value; applied to `@`, it runs:

```xetal
ᵘa̲nswer ← { @ → 42 }
ᵘa̲nswer @                                          ⍝ 42
p̲i @                                               ⍝ 3.141592653589793
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short, and next time

- A function is a value.
- A quote passes it, and a name can hold it.
- Functions can take functions, and return them: reduce, scan, each, power, table, inner, and your own.
- Every function is built of one-argument functions (currying): at most one argument on its left, one on its right, and partial application.

The next episode is about joining functions together: pipelines, composition and trains. This one ends with a preview: two functions composed into one, the same two as a train, and three as a fork, which gives the mean:

```xetal
'n̲eg 'a̲bs c̲ompose -4                               ⍝ -4
[n̲eg a̲bs] -4                                       ⍝ -4
['+ r̲/ ÷ t̲ally] 1 2 3 4                            ⍝ 2.5
```

Before then, try the episode's exercise in [X_eTaL in your browser](https://softwarewrighter.github.io/X_eTaL/): write a function that takes a function, and pass it a built-in and one of your own.

---

<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/12/07: "Every function takes one argument" was misleading: it reads as if a function's arguments all go on its right. The section is retitled and says both halves, as X_eTaL's docs now do (<a href="https://github.com/softwarewrighter/X_eTaL/commit/171db24a">171db24a</a>, <a href="https://github.com/softwarewrighter/X_eTaL/commit/4626d97a">4626d97a</a>): a function is built of one-argument functions, and a call takes at most one argument on its left and one on its right; an example of a strand as one argument is added. The video keeps its original wording. <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-12-04-array-languages-xetal-video-functions.md">History</a>.]</em></p>
