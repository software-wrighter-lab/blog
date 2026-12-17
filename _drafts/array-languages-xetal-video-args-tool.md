---
layout: post
title: "Array Languages #40: A Command-Line Tool in X_eTaL, head, Step by Step"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, command-line, cli, head, args, libraries, xetal-path, shebang, raw-strings, standard-input, pipes, doc-tests, types, video, teaching]
keywords: "X_eTaL command-line tool, head in X_eTaL, ARGS, command-line arguments, Args library, options and help, NGET read a file, PANIC exit code, XETAL_PATH, library not found, use a library, shebang, executable script, doc tests, xetal doc --test, xetal type, array languages video series"
abstract: "Fortieth in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL builds a second program, a small command-line tool: head, the first lines of a file. It is built step by step in the shell and run after every step: the words on the command line, reading a file, the first ten lines by where its newlines are, the Args library for counts and options, help as a one-line string, a clear mistake with exit code 1, standard input so it works in a pipe, then help on several lines as a raw string that quotes an example, and a version, and last, a file that runs like any other command. Adding the pipe found a regression in X_eTaL, since fixed."
series: "Array Languages"
series_part: 40
date: 2026-12-18 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=wdnYm4t_FjM"
video_title: "A Command-Line Tool in X_eTaL: Array Languages #20"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-libraries"
    title: "X_eTaL-libraries"
---

<!-- DRAFT (2026-12-17), Mike: "start on a draft for the next AL video in the AL series; use block-glass-prompt.jpg".
     Written from X_eTaL-video lessons/al-16-args-tool, UNCOMMITTED in Mike's checkout on 2026-12-17 08:46 (lesson.json, lesson.mjs,
     head.xtl, stages/01-08, notes.txt; the review page http://127.0.0.1:8427/X_eTaL-video/review/al-16-args-tool/). Every block
     rendered with X_eTaL-video's bin/xetal render; every run repeated as lesson.mjs does (each stage copied to head.xtl, notes.txt
     "first line".."twelfth line", no final newline, from 53e973f; XETAL_PATH = X_eTaL-libraries/libs/Args/src). stages/NN is the program after a step; stage 04 serves steps 4 and 5,
     stage 10 = head.xtl. head.xtl: 47 lines = 28 code, 12 comments, 7 blank. UPDATED 2026-12-17 ~10:00 for the 11-step lesson
     (help and version as raw strings, mistakes, standard input, pipes), run at the pin 530594b8, which has X_eTaL dfa83942 (pipes read
     again; the regression the stdin step found, docs/xetal-asks.md). lesson.json, lesson.mjs and stages 06-10 still uncommitted then.
     REDONE at X_eTaL-video d35ae92 (outline.md, stages 01-10, head.xtl 41 lines = 24 code, 11 comments, 6 blank; then the four-line help, uncommitted at 11:03, 42 = 25+11+6), all re-run here at
     530594b8 and the sections rewritten in the new order. Was: PENDING REDO (Mike to the -video agent, 2026-12-17): help first as a ONE-LINE string; later a multi-line raw-string help that holds
     nested quotes (the point of the raw string), with -h/--help and -v/--version on one line; the version a one-line string, not raw;
     a more compact final listing (one page). Rewrite the Help, Version and finished-program sections from the redone stages.
     Lead image: Mike's block-glass-prompt.jpg (Dropbox), green keyed to transparency, clipped to the window (no shadow), contrast raised and edges made more opaque; a dark-mode pair (-dark, luminance inverted) so the prompt shows on both. no-invert.
     TODO: the Code links are live (d35ae92); the Args anchor on the libraries page; the "Every stage"
     details (stages-md.sh) once pushed; the date by the upload (12/18 a guess); re-check
     against the final lesson; Mike's go. -->

<img src="{{ '/assets/images/posts/block-glass-prompt.webp' | relative_url }}" class="post-marker no-invert theme-light-only" alt="A terminal window made of clear glass: a title bar with three small buttons, and a prompt, a greater-than sign and a cursor, raised in the glass, on a transparent background" style="width: 205px;">
<img src="{{ '/assets/images/posts/block-glass-prompt-dark.webp' | relative_url }}" class="post-marker no-invert theme-dark-only" alt="" style="width: 205px;">

The latest episode of my video series on array programming writes a second program, a small command-line tool: head, which prints the first lines of a file, ten unless you ask for more or fewer. It has help and a version, it works in a pipe, and it says clearly when it is used wrong. It is built in the shell, one step at a time, and run after every step. A library reads the words on the command line, and at the end the file runs like any other command.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [A Command-Line Tool in X_eTaL: Array Languages #20](https://www.youtube.com/watch?v=wdnYm4t_FjM)<br>[![Video](https://img.youtube.com/vi/wdnYm4t_FjM/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=wdnYm4t_FjM) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Live pages** | [the libraries page](https://softwarewrighter.github.io/X_eTaL-libraries/), [Args](https://softwarewrighter.github.io/X_eTaL-libraries/#Args/example) |
| **Code** | [the finished program](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-16-args-tool/head.xtl) (as typed), [the stages](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-16-args-tool/stages), [Args](https://github.com/softwarewrighter/X_eTaL-libraries/tree/main/libs/Args), [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [Your First X_eTaL Program](/2026/12/16/array-languages-xetal-video-first-program/), [X_eTaL Tools](/2026/12/04/programming-language-tools-xetal/), [X_eTaL-libraries](/2026/10/09/array-languages-xetal-libraries/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## The words on the command line

The test file, notes.txt, has twelve lines: "first line", "second line" and so on, down to "twelfth line". Each step is the whole program, saved as head.xtl and run with `xetal run head.xtl` and the tool's own words after it.

The first program is one name. `⎕ARGS`{:.language-xetal} is the words on the command line, as a list of boxed texts:

```xetal
⎕ARGS
```

```
$ xetal run head.xtl -3 notes.txt
┌→─────────────────┐
│ ┌→─┐ ┌→────────┐ │
│ │-3│ │notes.txt│ │
│ └──┘ └─────────┘ │
└∊─────────────────┘
```

Next, open the file the first word names. `⎕N̲GET`{:.language-xetal} reads a whole file as text:

```xetal
⎕N̲GET d̲isclose f̲irst ⎕ARGS
```

```
$ xetal run head.xtl notes.txt | tail -3
tenth line
eleventh line
twelfth line
```

The whole file, down to the twelfth line.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The first ten lines

Head finds where each line ends, the positions of the newlines, and takes the text up to the tenth one. A shorter file is printed whole:

```xetal
⍝│ u:h_ead (n, t): the first n lines of the text t.
ᵘh̲ead ← { n t →
  e ← w̲here t = f̲irst "\n"
  n ≥ t̲ally e ? t
  ((n s̲elect e) − 1) t̲ake t
}

10 ᵘh̲ead ⎕N̲GET d̲isclose f̲irst ⎕ARGS
```

```
$ xetal run head.xtl notes.txt | tail -3
eighth line
ninth line
tenth line
```

`w̲here`{:.language-xetal} gives the positions where a comparison is true; `?` returns early, here the whole text when it has no more than `n` lines. Now ask for three lines, and `-3` is taken as the name of the file:

```
$ xetal run head.xtl -3 notes.txt
error[io]: []N_GET: -3: No such file or directory (os error 2)
 --> head.xtl:8:12
  |
8 | 10 u:h_ead []N_GET d_isclose f_irst []ARGS
  |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

Reading the words by hand gets hard fast. A library does it for us.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A library for the words

`u̲se<`{:.language-xetal} brings in a library, here Args from [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries), with a short prefix, `ar:`. Run it, and the library is not found:

```
$ xetal run head.xtl -3 notes.txt
error[library-not-found]: no library "Args" (looked for Args.xtl and Args.xtlm beside head.xtl, in userlibs/, in XETAL_PATH and among the standard libraries)
```

The message says where X_eTaL looked: beside the file, in a folder of user libraries, in a path variable and among its standard libraries. So add the library's folder to the path:

```
$ export XETAL_PATH=~/X_eTaL-libraries/libs/Args/src
```

Main takes the words. `ᵃʳc̲ount`{:.language-xetal} gives the number after a dash, or ten; `ᵃʳr̲est`{:.language-xetal} gives the words that are not options, here the one file:

```xetal
"ar:" u̲se< "Args"

ᵘm̲ain ← { w →
  n ← 10 ᵃʳc̲ount w
  f ← (e̲nclose "-n") ᵃʳr̲est w
  n ᵘh̲ead ⎕N̲GET d̲isclose f̲irst f
}

ᵘm̲ain ⎕ARGS
```

```
$ xetal run head.xtl -3 notes.txt
first line
second line
third line
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Dash n

Head also takes `-n` and a number. `ᵃʳo̲r`{:.language-xetal} gives the value of `-n`, or a default, here the count, as text; `n̲umbers`{:.language-xetal} turns it into a number:

```xetal
ᵘm̲ain ← { w →
  d ← f̲ormat 10 ᵃʳc̲ount w
  n ← f̲loor f̲irst n̲umbers ("-n", d) ᵃʳo̲r w
  f ← (e̲nclose "-n") ᵃʳr̲est w
  n ᵘh̲ead ⎕N̲GET d̲isclose f̲irst f
}
```

```
$ xetal run head.xtl -n 2 notes.txt
first line
second line
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Help

The first text head prints of its own is its usage, a string on one line in double quotes. `-h` or `--help` returns it early; `ᵃʳh̲elp?`{:.language-xetal} asks whether either was given:

```xetal
usage ← "usage: head.xtl [-N | -n N] FILE  (the first N lines, 10 by default)"

ᵘm̲ain ← { w →
  ᵃʳh̲elp? w ? usage
  ⋯
}
```

```
$ xetal run head.xtl --help
usage: head.xtl [-N | -n N] FILE  (the first N lines, 10 by default)
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Mistakes

Two files is a mistake, and so, for now, is none. `⎕P̲ANIC`{:.language-xetal} stops the program with a short message, and the exit code is 1, so a script can tell that it failed:

```xetal
  1 ≠ t̲ally f ? ⎕P̲ANIC "head.xtl: give one file (see --help)"
```

```
$ xetal run head.xtl notes.txt notes.txt 2>&1 | head -1
error[panic]: head.xtl: give one file (see --help)
$ xetal run head.xtl notes.txt notes.txt 2>/dev/null; echo $?
1
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Standard input

Now no file means standard input. `ᵘt̲ext`{:.language-xetal} gets the file, or standard input when no file is named; more than one file is still a mistake:

```xetal
ᵘt̲ext ← { f →
  0 = t̲ally f ? ⎕N̲GET "/dev/stdin"
  ⎕N̲GET d̲isclose f̲irst f
}

  1 < t̲ally f ? ⎕P̲ANIC "head.xtl: one file at most (see --help)"
  n ᵘh̲ead ᵘt̲ext f
```

So head works in a pipe, after `cat`, and with a redirect from a file:

```
$ cat notes.txt | xetal run head.xtl -2
first line
second line
$ xetal run head.xtl -2 < notes.txt
first line
second line
```

Adding this step found a regression in X_eTaL: a recent change read every file by seeking to its end, and a pipe cannot seek, so reading standard input from a pipe failed with "Illegal seek" (a redirect from a file still worked). It is fixed in [dfa83942](https://github.com/softwarewrighter/X_eTaL/commit/dfa83942), with the first tests that read from a pipe.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Help on several lines, and a version

The help grows to four lines, and the last quotes an example command, quotes and all. A raw string holds both: an `r` before the opening quote, and the text runs over as many lines as it needs, exactly as typed. Since this one holds double quotes of its own, it is marked with a `#` at both ends, and it ends only at a quote followed by a `#`. The version is a plain string again, on one line, printed for `-v` or `--version`:

```xetal
usage ← r#"usage: head.xtl [-N | -n N] [FILE]
  -N, -n N  the first N lines (10 by default)
  -h, --help  -v, --version  this help, the version
With no FILE, standard input: "seq 9 | head.xtl -3"."#

version ← "head.xtl 1.0 (2026-12-17)"

  0 < ("-v" ᵃʳf̲lag? w) + "--version" ᵃʳf̲lag? w ? version
```

```
$ xetal run head.xtl --help
usage: head.xtl [-N | -n N] [FILE]
  -N, -n N  the first N lines (10 by default)
  -h, --help  -v, --version  this help, the version
With no FILE, standard input: "seq 9 | head.xtl -3".
$ xetal run head.xtl --version
head.xtl 1.0 (2026-12-17)
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A command, checked

Last, make it a command. A first line, `#!/usr/bin/env xetal`, names X_eTaL as the program that runs it. Make the file executable, and it takes its place in a pipe like any other tool, here the first three of a thousand numbers:

```
$ chmod +x head.xtl
$ seq 1000 | ./head.xtl -3
1
2
3
```

Head has an example in its comment, with the answer, and `xetal doc --test` runs every example in the file:

```xetal
⍝│ u:h_ead (n, t): the first n lines of the text t.
⍝│ >> 2 u:h_ead "a\nb\nc\n"
⍝│ a
⍝│ b
```

```
$ xetal doc --test head.xtl
doc tests in head.xtl: 1 example
u:h_ead >> 2 u:h_ead "a\nb\nc\n" ... ok
doc test result: ok. 1 passed; 0 failed
```

`xetal type` lists the type of every definition. Head takes a whole number and a text and gives a text; text and main take the boxed words. None of these types was written down:

```
$ xetal type head.xtl
usage : Char
version : Char
u:h_ead : Int -> Char -> Char
u:t_ext : Box Char -> Char
u:m_ain : Box Char -> Char
Char
```

The finished head.xtl is 42 lines: 25 of code, 11 of comments and 6 blank.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

A second X_eTaL program: a command-line tool, built step by step and run from the shell after every step. A library reads the words, strings hold text of one line or many, standard input makes it work in a pipe, and it runs like any other command. The exercise: write tail, the last lines of a file, starting from head, with the same options. Next time: tuples, structured data, and files that hold only data, written in X_eTaL itself.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

- **A real tool, small.** Head takes a count, `-n`, help and a version; it says clearly when it is used wrong, exits with 1 when it fails, and works in a pipe, in 25 lines of code.
- **One step at a time.** Each step is the whole program, run from the shell; two mistakes are made on purpose, and X_eTaL's messages say what went wrong and where.
- **Text is an array.** Finding the lines takes no loop: compare every character with a newline at once, find where they are, pick the Nth and take up to it.
- **Let a library read the words.** Args turns the command line into a count, options, help and the files, so main stays a few lines long.
- **A tool among tools.** Standard input, pipes, redirects, a `#!` line and `chmod +x`.

The X_eTaL it shows:

| Feature | In head.xtl |
|---------|-------------|
| Running a program | `xetal run FILE words…`; `⎕ARGS`{:.language-xetal}, the words, as boxed texts |
| Files | `⎕N̲GET`{:.language-xetal} reads a whole file as text, and `/dev/stdin` reads standard input |
| Functions | `{ n t → … }`{:.language-xetal}, user names with the `u:` prefix, local names with `←` |
| Returning early | a guard, `condition ? value` |
| Arrays of text | `=` against every character at once; `w̲here`{:.language-xetal}, `s̲elect`{:.language-xetal}, `t̲ake`{:.language-xetal}, `t̲ally`{:.language-xetal}, `f̲irst`{:.language-xetal} |
| Boxes and conversions | `e̲nclose`{:.language-xetal}, `d̲isclose`{:.language-xetal}; `f̲ormat`{:.language-xetal} (number to text), `n̲umbers`{:.language-xetal} (text to numbers), `f̲loor`{:.language-xetal} |
| Booleans are numbers | `0 < (-v given) + (--version given)` is an "or" |
| Libraries | `"ar:" u̲se< "Args"`{:.language-xetal}, a prefix; searched beside the file, in `userlibs/`, in `XETAL_PATH` and among the standard libraries |
| Args | `ᵃʳc̲ount`{:.language-xetal}, `ᵃʳr̲est`{:.language-xetal}, `ᵃʳo̲r`{:.language-xetal}, `ᵃʳh̲elp?`{:.language-xetal}, `ᵃʳf̲lag?`{:.language-xetal} |
| Strings | one line in double quotes; a raw string, `r"…"`, over several lines exactly as typed; `r#"…"#` holding quotes of its own |
| Errors | `error[io]`, `error[library-not-found]`, with the place in the source; `⎕P̲ANIC`{:.language-xetal} stops with a message and exit code 1 |
| A command | `#!/usr/bin/env xetal`, then `chmod +x` |
| Checking | doc tests in comments (`xetal doc --test`); types worked out, none written (`xetal type`); `xetal lint` clean |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The finished program

```xetal
⍝!/usr/bin/env xetal
⍝│ head.xtl: the first lines of a file, or of standard input.
"ar:" u̲se< "Args"

⍝│ Printed for -h or --help.
usage ← r#"usage: head.xtl [-N | -n N] [FILE]
  -N, -n N  the first N lines (10 by default)
  -h, --help  -v, --version  this help, the version
With no FILE, standard input: "seq 9 | head.xtl -3"."#

⍝│ Printed for -v or --version.
version ← "head.xtl 1.0 (2026-12-17)"

⍝│ u:h_ead (n, t): the first n lines of the text t.
⍝│ >> 2 u:h_ead "a\nb\nc\n"
⍝│ a
⍝│ b
ᵘh̲ead ← { n t →
  e ← w̲here t = f̲irst "\n"
  n ≥ t̲ally e ? t
  ((n s̲elect e) − 1) t̲ake t
}

⍝│ u:t_ext f: the text of the file named in f, or of standard input.
ᵘt̲ext ← { f →
  0 = t̲ally f ? ⎕N̲GET "/dev/stdin"
  ⎕N̲GET d̲isclose f̲irst f
}

⍝│ u:m_ain w: the usage or the version when asked for, else the head of
⍝│ the file the words w name, or of standard input.
ᵘm̲ain ← { w →
  ᵃʳh̲elp? w ? usage
  0 < ("-v" ᵃʳf̲lag? w) + "--version" ᵃʳf̲lag? w ? version
  d ← f̲ormat 10 ᵃʳc̲ount w
  n ← f̲loor f̲irst n̲umbers ("-n", d) ᵃʳo̲r w
  f ← (e̲nclose "-n") ᵃʳr̲est w
  1 < t̲ally f ? ⎕P̲ANIC "head.xtl: one file at most (see --help)"
  n ᵘh̲ead ᵘt̲ext f
}

ᵘm̲ain ⎕ARGS
```

To run it, copy the as-typed file: [head.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-16-args-tool/head.xtl), and the file it reads, [notes.txt](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-16-args-tool/notes.txt).
