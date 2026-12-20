---
layout: post
title: "Array Languages #43: Errors in X_eTaL, Stop, Check and Catch"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, errors, assertions, checks, panic, signal, exit, never-type, traps, try-catch-finally, retry, macros, video, teaching]
keywords: "X_eTaL errors, PANIC, SIGNAL, error codes, EXIT status, the Never type, check, assert, TRAP, RECOVER, ECODE, EMESSAGE, HALT rethrow, RETRY, ENSURE finally, try catch finally, System macros, code strings, Unit value, ages.xtl, array languages video series"
abstract: "Forty-third in the Array Languages series, and the last of 2026: the episode of the video series that teaches array programming with X_eTaL takes up errors. It starts where the last episode left off, with a function that panics on a negative age, and is run after every step: how a program stops (a panic, a signal with an error code of its own, an exit status) and the type of what never returns, Never; checks that report and go on, and assertions that stop; then try, catch and finally: a trap that recovers, catches by code and lets other errors go on, reads the error's message, retries, and cleans up whatever happens, and the System macros that write the same. Last, ages.xtl, the mean of the ages in a file, uses every part. The series then pauses for a new one, on stack languages, and resumes in 2027."
series: "Array Languages"
series_part: 43
date: 2026-12-20 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=3X-2Z4vrxYw"
video_title: "Errors in X_eTaL: Array Languages #23"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-19), Mike: "check -video for starting next video (the last one in the series this year; we are starting a new series after
     this, tomorrow's, video)"; lead image block-bosch-chutes.jpg; "recheck outline and preview".
     Written from X_eTaL-video lessons/al-19-errors at d3af246 (outline.md, stages 01-13, ages.xtl = stage 13, ages.txt, bad.txt, old.txt;
     title "Errors in X_eTaL: Array Languages #23"; rendered out/al-19-errors-youtube). Every block rendered with bin/xetal render; every
     step run at the pin 530594b8: 01, 03, 06 exit 1; 04 exits 3; 08, 10, 12 recover or clean up then stop with division-by-zero; the
     rest 0. The @ after a failed check is in the video's panel too (the Unit value, README.md of X_eTaL). ages.xtl: lint clean, 34 lines.
     Error panels abbreviated after the first of a kind (the 10 and 12 division-by-zero, the no-file panic of ages.xtl).
     Lead image: Mike's block-bosch-chutes.jpg (Dropbox), a full painting, used as-is (800px WebP), no-invert.
     Same date as Saw #24 (Sunday 12/20). The new series is named only as "on stack languages", no link until its first post is out.
     Video 3X-2Z4vrxYw. TODO: Mike's go. -->

<img src="{{ '/assets/images/posts/block-bosch-chutes.webp' | relative_url }}" class="post-marker no-invert" alt="A dark, strange painting of a chutes-and-ladders board in green, cream and orange squares, with long orange chutes sliding down it and wooden ladders up, small odd figures climbing and falling, and eyes on stalks and towers with eyes all around" style="width: 205px;">

The latest episode of my video series on array programming, and the last of this year, is about errors: how an X_eTaL program stops when something is wrong, how it checks a condition and goes on, and how it catches an error and recovers, X_eTaL's try, catch and finally. Along the way, the type of what never returns, Never. It ends with a small program that uses them all. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Errors in X_eTaL: Array Languages #23](https://www.youtube.com/watch?v=3X-2Z4vrxYw)<br>[![Video](https://img.youtube.com/vi/3X-2Z4vrxYw/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=3X-2Z4vrxYw) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | [ages.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-19-errors/ages.xtl) (as typed), [the steps](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-19-errors/stages), [the test files](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-19-errors), [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Arrays of Arrays in X_eTaL](/2026/12/19/array-languages-xetal-video-boxes/), [Tuples and Data Files in X_eTaL](/2026/12/18/array-languages-xetal-video-tuples-xtln/), [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A panic

The episode has four parts: stopping, checking, catching, and a program. Each step is a small file, run with `xetal run`. It starts where the last one ended: an age is never negative, so `ᵘa̲ge`{:.language-xetal} stops the program when it gets one.

```xetal
ᵘa̲ge ← { a → a < 0 ? ⎕P̲ANIC "an age is never negative"◆ a }
ᵘa̲ge 42
ᵘa̲ge -1
```

```
42
error[panic]: an age is never negative
 --> 01.xtl:1:26
  |
1 | u:a_ge := { a -> a < 0 ? []P_ANIC "an age is never negative"; a }
  |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

42 comes back; -1 stops the program, with the message, the place, and exit status 1.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Never

What type does a panic have? A function that only panics never gives a value, and its type says so:

```xetal
ᵘs̲top ← { m → ⎕P̲ANIC m }
ᵘa̲ge ← { a → a < 0 ? ⎕P̲ANIC "an age is never negative"◆ a }
```

```
$ xetal type never.xtl
u:s_top : Char -> Never
u:a_ge : Num a => a -> a
```

Never is the type of what never returns. That is why the panic can stand beside a number in `ᵘa̲ge`{:.language-xetal}'s guard, and the function still gives a number.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## An error of your own, and an exit

`⎕S̲IGNAL`{:.language-xetal} stops with an error code of its own, here `bad-age`. The code (lowercase letters, digits and hyphens) names the kind of error, so a handler can tell it from the others:

```xetal
ᵘa̲ge ← { a → a < 0 ? "bad-age" ⎕S̲IGNAL "an age is never negative"◆ a }
ᵘa̲ge -1
```

```
error[bad-age]: an age is never negative
 --> 03.xtl:1:26
  |
1 | u:a_ge := { a -> a < 0 ? "bad-age" []S_IGNAL "an age is never negative"; a }
  |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

`⎕E̲XIT`{:.language-xetal} stops quietly with a status for the shell. It prints nothing, because an exit is not an error:

```xetal
⎕E̲XIT 3
"never printed"
```

```
$ xetal run exit.xtl
$ echo $?
3
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Checks and assertions

A check tests a condition. When it fails it reports, with the place, on standard error, and the program goes on. The `@` is the check's own value, X_eTaL's Unit value, the value that carries nothing:

```xetal
"1 > 2" c̲heck< "one is not more than two"
"after the check"
```

```
check failed: 1 > 2 (one is not more than two) [05.xtl:1]
@
after the check
```

An assertion is the same test, but it stops, as Rust's `assert!` does:

```xetal
"1 > 2" a̲ssert< "one is not more than two"
"never printed"
```

```
error[assertion]: assertion failed: 1 > 2 (one is not more than two)
 --> 06.xtl:1:1
  |
1 | "1 > 2" a_ssert< "one is not more than two"
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A trap: try and catch

Now catching. The trap from the end of last time: the body, a function of `@`, is the try; the handler takes the error `e` and answers. Here it recovers, with a value of the body's type:

```xetal
'{ @ → ⎕N̲GET "no/such/file" } ⎕T̲RAP '{ e → ⎕R̲ECOVER "no file, so nothing" }
```

```
no file, so nothing
```

A handler can catch by code and let every other error go on as it was. `ᵘl̲oad`{:.language-xetal} recovers only from `io` errors, with no text; `⎕H̲ALT`{:.language-xetal} sends anything else on, a rethrow. The missing file gives no text, and a division by zero still stops:

```xetal
ᵘl̲oad ← { f →
  '{ @ → ⎕N̲GET f } ⎕T̲RAP '{ e →
    (⎕E̲CODE e) m̲atch "io" ? ⎕R̲ECOVER ""
    ⎕H̲ALT e }
}
t̲ally ᵘl̲oad "no/such/file"
'{ @ → 1 d̲iv 0 } ⎕T̲RAP '{ e → (⎕E̲CODE e) m̲atch "io" ? ⎕R̲ECOVER 0◆ ⎕H̲ALT e }
```

```
0
error[division-by-zero]: division by zero
 --> 08.xtl:7:9
  |
7 | '{ @ -> 1 d_iv 0 } []T_RAP '{ e -> ([]E_CODE e) m_atch "io" ? []R_ECOVER 0; []H_ALT e }
  |         ^^^^^^^^
```

What went wrong? `⎕E̲CODE`{:.language-xetal} and `⎕E̲MESSAGE`{:.language-xetal} give the error's code and its message:

```xetal
'{ @ → "bad-age" ⎕S̲IGNAL "an age is never negative" } ⎕T̲RAP '{ e →
  ⎕R̲ECOVER (⎕E̲CODE e) c̲at ": " c̲at ⎕E̲MESSAGE e }
```

```
bad-age: an age is never negative
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Finally, and retry

`⎕E̲NSURE`{:.language-xetal} is the finally: its cleanup runs whether the body gives a value or an error. After the division by zero, the cleanup runs and the error goes on:

```xetal
'{ @ → p̲rint! "working"◆ 2 } ⎕E̲NSURE '{ @ → p̲rint! "cleaned up" }
'{ @ → 1 d̲iv 0 } ⎕E̲NSURE '{ @ → p̲rint! "cleaned up" }
```

```
working
cleaned up
2
cleaned up
error[division-by-zero]: division by zero
```

A handler can also answer `⎕R̲ETRY`{:.language-xetal}, to run the body again. This body is busy twice, then done (X_eTaL stops a retry after 1000 runs, with `error[retry-limit]`):

```xetal
ʰn! ← 0
'{ @ →
  ʰn! ← ʰn! + 1◆ p̲rint! ʰn!
  ʰn! < 3 ? "busy" ⎕S̲IGNAL "not yet"
  "done" } ⎕T̲RAP '{ e → ⎕R̲ETRY e }
```

```
1
2
3
done
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The macros

X_eTaL's System macros, built into every file (not user macros), write the same traps, shorter: `t̲ry<`{:.language-xetal} with `r̲ecover<`{:.language-xetal}, `c̲atch<`{:.language-xetal} by the code of the error, and `f̲inally<`{:.language-xetal}:

```xetal
c"1 d̲iv 0" t̲ry< c#"@ r̲ecover< "-1""#
c#"⎕N̲GET "no/such/file""# t̲ry< c###""io" c̲atch< c##"@ r_ecover< c#""none""#"##"###
c"1 d̲iv 0" f̲inally< c#"p̲rint! "cleaned up""#
```

```
-1
none
cleaned up
error[division-by-zero]: division by zero
```

Each macro takes its code as a code string, `c#"…"#`, and a code string inside another takes one more `#`, so the quotes inside need no escapes. Unlike a raw string, which is plain text, the code inside is parsed before the macro runs, drawn decorated, and checked by `xetal lint`: a made-up function two levels down is a lint error.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A program: ages.xtl

The last step puts every part together: ages.xtl, the mean of the ages in a file, one a line.

- `ᵘa̲ge`{:.language-xetal} signals `bad-age` for a negative age.
- `ᵘl̲oad`{:.language-xetal} is try and catch: a missing file gives no text, and any other error goes on.
- `ᵘm̲ean`{:.language-xetal} checks for an age over 120 with `c̲heck<`{:.language-xetal}, and goes on.
- `ᵘm̲ain!`{:.language-xetal} catches `bad-age` and tells it, and prints `checked FILE` in a finally. The `!` marks a function with an effect, and lint asks for it.

Three test files: ages.txt holds 34, 29 and 42; bad.txt has -3 in the middle; old.txt has 131.

```
$ ./ages.xtl ages.txt
checked ages.txt
35.0
$ ./ages.xtl bad.txt
checked bad.txt
bad age: an age is never negative
$ ./ages.xtl old.txt
check failed: 120 >= 'm_ax r_/ a (an age over 120) [./ages.xtl:19]
checked old.txt
69.0
$ ./ages.xtl no/such.txt
checked no/such.txt
no ages
$ ./ages.xtl
error[panic]: ages.xtl: give one file
```

`checked` comes first because the finally runs before the program prints its value. And the types, none written:

```
$ xetal type ages.xtl
u:a_ge : Num a => a -> a
u:l_oad : Char -> Char
u:m_ean : Char -> Char
u:m_ain! : Box Char -> Char
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

Stop: `⎕P̲ANIC`{:.language-xetal}, `⎕S̲IGNAL`{:.language-xetal} with a code of your own, `⎕E̲XIT`{:.language-xetal} with a status; what never returns has the type Never. Check: `c̲heck<`{:.language-xetal} reports and goes on, `a̲ssert<`{:.language-xetal} stops. Catch: `⎕T̲RAP`{:.language-xetal} with `⎕R̲ECOVER`{:.language-xetal}, catching by code with `⎕E̲CODE`{:.language-xetal} and `⎕H̲ALT`{:.language-xetal}, `⎕R̲ETRY`{:.language-xetal}, and `⎕E̲NSURE`{:.language-xetal} for finally, or the macros `t̲ry<`{:.language-xetal}, `c̲atch<`{:.language-xetal} and `f̲inally<`{:.language-xetal}.

The exercise: make ages.xtl exit with status 2 on a bad age, after telling it, and still print `checked`.

This is the last episode of the series this year. The videos take a break for a new series, on stack languages; Array Languages resumes in 2027, with strings and glyphs, and more.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- **Three ways to stop.** A panic for a bug, a signal with a code of its own for an error a caller may handle, and an exit with a status for the shell.
- **Never is a type.** What never returns can stand anywhere a value is expected, so a guard can panic and the function keeps its type.
- **Report or stop.** A check reports a failed condition and goes on; an assertion stops.
- **Catch only what you can handle.** A trap recovers from the errors it knows by their code and lets every other one go on, so nothing is swallowed by accident.
- **Clean up whatever happens.** `⎕E̲NSURE`{:.language-xetal}, the finally, runs on a value and on an error alike, and the System macros write all of it shorter.

The X_eTaL it shows:

| Feature | In this episode |
|---------|-----------------|
| Stopping | `⎕P̲ANIC`{:.language-xetal}; `⎕S̲IGNAL`{:.language-xetal} with a code (`error[bad-age]`); `⎕E̲XIT`{:.language-xetal} with a status |
| Never | `u:s_top : Char -> Never`; a panic beside a value in a guard |
| Checks | `c̲heck<`{:.language-xetal} (reports and goes on), `a̲ssert<`{:.language-xetal} (`error[assertion]`) |
| Unit | `@`, the value that carries nothing: a check's value, and the argument of a body `{ @ → … }`{:.language-xetal} |
| Try and catch | `⎕T̲RAP`{:.language-xetal}, `⎕R̲ECOVER`{:.language-xetal}; by code with `⎕E̲CODE`{:.language-xetal} and `m̲atch`{:.language-xetal}; `⎕H̲ALT`{:.language-xetal} to rethrow; `⎕E̲MESSAGE`{:.language-xetal} |
| Finally and retry | `⎕E̲NSURE`{:.language-xetal}; `⎕R̲ETRY`{:.language-xetal} (at most 1000 runs, then `error[retry-limit]`) |
| System macros | `t̲ry<`{:.language-xetal}, `r̲ecover<`{:.language-xetal}, `c̲atch<`{:.language-xetal}, `f̲inally<`{:.language-xetal}; code strings `c#"…"#`, nested with one more `#` |
| A program | `#!`, `⎕ARGS`{:.language-xetal}, `n̲umbers`{:.language-xetal}, `f̲loat`{:.language-xetal}, `÷`; a `!` name for a function with an effect; `xetal type`, `xetal lint` |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The finished program

```xetal
⍝!/usr/bin/env xetal
⍝│ ages.xtl FILE: the mean of the ages in a file, one a line.

⍝│ u:a_ge a: the age a, or an error of its own when it is negative.
ᵘa̲ge ← { a → a < 0 ? "bad-age" ⎕S̲IGNAL "an age is never negative"◆ a }

⍝│ u:l_oad f: the text of the file f, or no text when it is missing.
⍝│ Any other error goes on.
ᵘl̲oad ← { f →
  '{ @ → ⎕N̲GET f } ⎕T̲RAP '{ e →
    (⎕E̲CODE e) m̲atch "io" ? ⎕R̲ECOVER ""
    ⎕H̲ALT e }
}

⍝│ u:m_ean t: the mean of the ages in the text t.
ᵘm̲ean ← { t →
  a ← 'ᵘa̲ge e̲ach n̲umbers t
  0 = t̲ally a ? "no ages"
  "120 >= 'm_ax r_/ a" c̲heck< "an age over 120"
  f̲ormat ('+ r̲/ a) ÷ f̲loat t̲ally a
}

⍝│ u:m_ain! w: the mean age in the file the words w name. A bad age
⍝│ is caught and told; "checked" is printed whatever happens.
ᵘm̲ain! ← { w →
  1 ≠ t̲ally w ? ⎕P̲ANIC "ages.xtl: give one file"
  f ← d̲isclose f̲irst w
  b ← '{ @ → ᵘm̲ean ᵘl̲oad f } ⎕T̲RAP '{ e →
    (⎕E̲CODE e) m̲atch "bad-age" ? ⎕R̲ECOVER "bad age: " c̲at ⎕E̲MESSAGE e
    ⎕H̲ALT e }
  '{ @ → b } ⎕E̲NSURE '{ @ → p̲rint! "checked " c̲at f }
}

ᵘm̲ain! ⎕ARGS
```

To run it, copy the as-typed file, [ages.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-19-errors/ages.xtl), and the [test files](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-19-errors) ages.txt, bad.txt and old.txt, then `./ages.xtl ages.txt`.
