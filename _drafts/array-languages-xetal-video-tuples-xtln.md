---
layout: post
title: "Array Languages #41: Tuples and Data Files in X_eTaL"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, tuples, records, structured-data, xtln, data-files, pattern-matching, types, json, toml, yaml, command-line, video, teaching]
keywords: "X_eTaL tuples, tuple types, tuple patterns, records, structured data, .xtln files, X_eTaL Notation, data only, xetal data, data --types, data --json, data import, field, XGET, XPUT, typed read, JSON TOML YAML conversion, serde, adduser, array languages video series"
abstract: "Forty-first in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL takes up tuples and data files. It starts with a pair, (\"port\", 8080), and is run after every step: a tuple's type, patterns that take it apart, a function that gives back two values, the type error of a tuple used as an array, and a record of name-value pairs. Then the same record in a .xtln file (.xtln is short for X_eTaL Notation), which holds only data: printed with its types and as JSON, converted to TOML and YAML and back, imported by a program that finds the port, read with a type check, and changed by a small tool, adduser, that refuses a name already there."
series: "Array Languages"
series_part: 41
date: 2026-12-18 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=KyMOgbmSgB4"
video_title: "Tuples and Data Files in X_eTaL: Array Languages #21"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
---

<!-- DRAFT (2026-12-17), Mike: "start draft for tomorrows al video al series post, using block-notations.jpg"; "see -video repo for topic, outline later";
     "check -video for updated file, outline, preview".
     Written from X_eTaL-video lessons/al-17-tuples: outline.md, stages 01-09 and 08-wrong, adduser.xtl, settings.xtln, next/ at 4999100,
     and 8aca2eb (the conversion scenes, stages/06-toml.xtl, settings.toml, outline 13a-13e). Final render out/al-17-tuples-youtube (12:50; lesson.json 11:45,
     only narration wording uncommitted); title "Tuples and Data Files in X_eTaL: Array Languages #21"; the post follows its 27 chapters. Every block rendered with X_eTaL-video's bin/xetal render; every run repeated
     as lesson.mjs does (stage copied in, fresh settings.xtln and settings.toml, XETAL_PATH unset; roundtrip.xtl from work/xetal/demos/xtln
     with XETAL_PATH there). All outputs match the lesson: 04 and 08-wrong exit 1, the second adduser exits 1; adduser lint clean.
     Lead image: Mike's block-notations.jpg (Dropbox), a full drawing, used as-is (800px WebP), no-invert.
     TODO: the date by the upload (12/18 a guess); re-check after upload; Mike's go. -->

<img src="{{ '/assets/images/posts/block-notations.webp' | relative_url }}" class="post-marker no-invert" alt="A drawing on old paper: an exploded view of a set of nested wooden boxes with a latch, gears and a spring, each part labeled with its size and material, a chart of opening force, a checklist of things to test, and a woman sketched at the bottom, thinking" style="width: 205px;">

The latest episode of my video series on array programming is about tuples and data files. A tuple holds a few values of different types together, like a name and a number. A `.xtln` file, for X_eTaL Notation, holds only data, written as X_eTaL values: settings a program can read with their types checked, and change. It starts with one pair, ("port", 8080), and ends with a small tool that adds a user to a settings file. As before, it is built one step at a time and run after every step.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Tuples and Data Files in X_eTaL: Array Languages #21](https://www.youtube.com/watch?v=KyMOgbmSgB4)<br>[![Video](https://img.youtube.com/vi/KyMOgbmSgB4/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=KyMOgbmSgB4) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Code** | [adduser.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-17-tuples/adduser.xtl) (as typed), [settings.xtln](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-17-tuples/settings.xtln), [the steps](https://github.com/softwarewrighter/X_eTaL-video/tree/main/lessons/al-17-tuples/stages), [the converters](https://github.com/softwarewrighter/X_eTaL/tree/main/demos/xtln), [X_eTaL](https://github.com/softwarewrighter/X_eTaL) |
| **Related posts** | [A Command-Line Tool in X_eTaL](/2026/12/17/array-languages-xetal-video-args-tool/), [Your First X_eTaL Program](/2026/12/16/array-languages-xetal-video-first-program/), [X_eTaL Tools](/2026/12/04/programming-language-tools-xetal/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## A pair

Each step is a small file, run with `xetal run`, and its types are shown with `xetal type`. A tuple is values in parentheses, separated by commas. This one is a pair, a name and a number:

```xetal
p ← ("port", 8080)
p
```

```
$ xetal run pair.xtl
("port", 8080)
$ xetal type pair.xtl
p : (Char, Int)
```

Its type says so: a text, then a whole number. No type was written; X_eTaL worked it out.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Taking it apart

A pattern takes the pair apart. `name` gets the first part and `port` the second, and each part keeps its own type, so `port + 1` is a number:

```xetal
p ← ("port", 8080)
(name, port) ← p
name
port + 1
```

```
port
8081
```

A function can give back a tuple. `ᵘs̲pan`{:.language-xetal} gives the smallest and the largest of a list as a pair, and a pattern takes them apart again, into `lo` and `hi`:

```xetal
ᵘs̲pan ← { x → ('m̲in r̲/ x, 'm̲ax r̲/ x) }
ᵘs̲pan 3 1 4 1 5 9 2 6
(lo, hi) ← ᵘs̲pan 3 1 4 1 5 9 2 6
hi − lo
```

```
(1, 9)
8
```

Its type was worked out too: span takes numbers and gives back a pair of the same kind of number.

```
u:s_pan : Num a => a -> (a, a)
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A tuple is not an array

An array of numbers takes `+ 1` all at once. A tuple does not:

```xetal
p ← ("port", 8080)
p + 1
```

```
$ xetal run pair.xtl
error[type-mismatch]: expected an array, found a tuple
 --> pair.xtl:2:1
  |
2 | p + 1
  | ^^^^^
  | - `p` is a (Char, Int)
  |
1 | p := ("port", 8080)
  |      -------------- `p` gets its type here
  = note: `+` has type Num a => a -> a -> a
```

The program does not run at all: the types are checked first, so nothing is printed before the error. The message says what `p` is and where it got that type.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A record

Pairs of a name and a value make a record. Here, a server: a host, a port, and whether it uses encryption (`1 = 0` is false). A pattern of the same shape takes out the values, and an underscore skips each name:

```xetal
server ← (("host", "x.local"), ("port", 8080), ("tls", 1 = 0))
((_, host), (_, port), (_, tls)) ← server
host
port
```

```
x.local
8080
```

Its type is its shape: three pairs, each a name and a value, the last value true or false.

```
server : ((Char, Char), (Char, Int), (Char, Bool))
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A data file

Now the settings go in a file of their own. A file ending in `.xtln`, short for **X_eTaL Notation**, holds only data: X_eTaL values with comments, and no code. This one holds the server and a list of users:

```xetal
⍝│ The settings of a small server.

⍝│ Where it listens.
server ← (("host", "x.local"), ("port", 8080), ("tls", 1 = 0))

⍝│ Who may sign in.
users ← "ada" "grace" "ken"
```

`xetal data` prints every value. The users are a list of texts, each in a box:

```
$ xetal data settings.xtln
server
(("host", "x.local"), ("port", 8080), ("tls", 0))
users
┌→────────────────────┐
│ ┌→──┐ ┌→────┐ ┌→──┐ │
│ │ada│ │grace│ │ken│ │
│ └───┘ └─────┘ └───┘ │
└∊────────────────────┘
```

With `--types` it gives the type of each value, worked out; with `--json`, the same values as JSON, for any other program (there, the 0 of tls is `false` again):

```
$ xetal data --types settings.xtln
server : ((Char, Char), (Char, Int), (Char, Bool))
users : Box Char
$ xetal data --json settings.xtln
{
  "server": {"host": "x.local", "port": 8080, "tls": false},
  "users": ["ada", "grace", "ken"]
}
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Other formats

<figure class="outdent-right">
<img src="{{ '/assets/images/posts/block-xtln-wordcloud.webp' | relative_url }}" class="no-invert" alt="A word cloud in many colors: XTLN, JSON, YAML, TOML, serde, serialization, deserialization, configuration, settings, format, notation, restore, save, data, human-readable" style="width: 320px;">
</figure>

X_eTaL comes with a demonstration program, [`roundtrip.xtl` in its `demos/xtln`](https://github.com/softwarewrighter/X_eTaL/tree/main/demos/xtln), that converts data from one form to another. It is written in X_eTaL with built-ins only, about 1,350 lines with its parts for each format, and it reads JSON, TOML, YAML or `.xtln` data and writes all four. From the JSON of the settings, here they are as TOML and as YAML:

```
$ xetal data --json settings.xtln > settings.json
$ xetal run roundtrip.xtl settings.json
...
== toml
server = { host = "x.local", port = 8080, tls = false }
users = ["ada", "grace", "ken"]
== yaml
server:
  host: "x.local"
  port: 8080
  tls: false
users: ["ada", "grace", "ken"]
...
```

Each form is checked by converting it back, and all four come out the same:

```
== read back
json: same
toml: same
yaml: same
xtln: same
```

On the way, though, the values have no types: the program holds each one as text with its kind (a string, a number, true or false) in one table of nodes, as `serde_json::Value` does in Rust. The converters are a demonstration, not a library: its JSON has no `\u` escapes, its TOML lacks dotted keys and multi-line strings, and its YAML is a subset.

A TOML list of texts goes straight in, with no conversion. With the same settings as `settings.toml`, `⎕L̲IST`{:.language-xetal} gives the users as boxed texts (it reads lists and tables of text only):

```xetal
users ← "settings.toml" ⎕L̲IST "users"
t̲ally users
```

```
3
```

Rust programmers will know the serde crate, which turns typed values into many formats and back. In X_eTaL today, `.xtln` files keep their types both ways; JSON, TOML and YAML work too, but for now without types. Reading JSON straight into a typed value, as `serde_json::from_str` does into a Rust struct, is the next step, and it has been asked of X_eTaL: reading `.xtln` from text, not only from a file, with the same type checks.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Bringing it in

A program brings in the data file with a prefix, as it would a library. `f̲ield<`{:.language-xetal} takes one part of the record by its name:

```xetal
"d:" d̲ata< "settings.xtln"
"port" f̲ield< "d:server"
t̲ally ᵈusers
```

```
8080
3
```

The port is 8080, as the last episode promised, and there are three users. `f̲ield<`{:.language-xetal} works on a name brought in this way, not on a local one.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Reading it, typed

Or a program can get one entry while it runs. `⎕X̲GET`{:.language-xetal} takes the file and the entry's name on the left, and on the right an example of the type it expects: here, an empty list of boxed texts, `0 r̲eshape e̲nclose ""`{:.language-xetal}.

```xetal
users ← ("settings.xtln", "users") ⎕X̲GET 0 r̲eshape e̲nclose ""
t̲ally users
```

```
3
```

Ask for a number instead, and `⎕X̲GET`{:.language-xetal} refuses. The file holds a list of texts and the program reads a number, so nothing wrong gets in:

```xetal
users ← ("settings.xtln", "users") ⎕X̲GET 0
t̲ally users
```

```
error[xtln-type]: settings.xtln: entry `users`: the file has type Box Char, the program reads Int
 --> read.xtl:1:37
  |
1 | users := ("settings.xtln", "users") []X_GET 0
  |                                     ^^^^^^^
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A tool that writes

<figure class="outdent-right">
<img src="{{ '/assets/images/posts/block-box-wrenches.webp' | relative_url }}" class="no-invert" alt="Two chrome box wrenches, crossed, each with a six-sided opening at both ends" style="width: 280px;">
</figure>

Last, a tool that adds a user. It wants exactly one name, and it gets the users typed. A name already there is a mistake (`⎕P̲ANIC`{:.language-xetal}, from the last episode). Otherwise `⎕X̲PUT`{:.language-xetal} writes the list back, with the new name at the end:

```xetal
⍝│ u:a_dd w: add the one user the words w name, unless already there.
ᵘa̲dd ← { w →
  1 ≠ t̲ally w ? ⎕P̲ANIC "adduser.xtl: give one name"
  users ← (file, "users") ⎕X̲GET 0 r̲eshape e̲nclose ""
  (f̲irst w) m̲ember? users ? ⎕P̲ANIC "adduser.xtl: already a user"
  _ ← file ⎕X̲PUT ("users", users c̲at w)
  "added " c̲at d̲isclose f̲irst w
}
```

Add linus, and the file ends with four users. Add linus again, and the tool refuses, with exit code 1, so a script can tell:

```
$ ./adduser.xtl linus
added linus
$ tail -1 settings.xtln
users := "ada" "grace" "ken" "linus"
$ ./adduser.xtl linus
error[panic]: adduser.xtl: already a user
 --> ./adduser.xtl:9:31
  |
9 |   (f_irst w) m_ember? users ? []P_ANIC "adduser.xtl: already a user"
  |                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
$ echo $?
1
```

`⎕X̲PUT`{:.language-xetal} writes the file in its standard form: the comments stay, but the blank line between the two entries goes. And the types, all worked out: the file name is a text, and add takes the boxed words and gives back a text.

```
$ xetal type adduser.xtl
file : Char
u:a_dd : Box Char -> Char
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short

Tuples hold values of different types together, patterns take them apart, and a record is pairs of a name and a value. A `.xtln` file holds only data, printed with `xetal data`, brought in with `d̲ata<`{:.language-xetal}, and read and written with `⎕X̲GET`{:.language-xetal} and `⎕X̲PUT`{:.language-xetal} with its types checked.

The exercise before the next episode: write the opposite tool, `deluser.xtl NAME`, which removes a user and refuses a name that is not there, with a failing exit code.

Next time: arrays of arrays, boxes and how to open them. The users were a list of boxes, each holding a text; open each box and count:

```xetal
w ← "ada" "grace" "ken"
'[t̲ally d̲isclose] e̲ach w
```

```
3 5 3
```

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Takeaways

<figure class="outdent-left">
<img src="{{ '/assets/images/posts/block-takeaways.webp' | relative_url }}" class="no-invert" alt="Two white Chinese takeout boxes with a red pagoda printed on the side and wire handles, open and full of noodles with beef, red pepper and green beans, a pair of wooden chopsticks standing in each" style="width: 280px;">
</figure>

- **Values that belong together.** A tuple keeps a few values of different types side by side, each with its own type; a record is a tuple of name-value pairs.
- **Patterns, not indexes.** `(lo, hi) ← …`{:.language-xetal} and `((_, host), (_, port), (_, tls)) ← server`{:.language-xetal} take a tuple apart by its shape.
- **The types catch it first.** A tuple used as an array, or a data file read as the wrong type, is an error before anything wrong runs, and the message says where.
- **Data in its own file.** A `.xtln` file is X_eTaL values and comments, no code: shown with its types, turned into JSON, TOML or YAML, and read and written by programs.
- **A tool that changes data.** adduser reads the users typed, refuses a name already there with exit code 1, and writes the list back.

The X_eTaL it shows:

| Feature | In this episode |
|---------|-----------------|
| Tuples | `("port", 8080)`, values in parentheses and commas; type `(Char, Int)` |
| Patterns | `(name, port) ← p`{:.language-xetal}; nested, with `_` to skip a part |
| Functions giving tuples | `ᵘs̲pan`{:.language-xetal}, type `Num a => a -> (a, a)`, worked out |
| Records | a tuple of name-value pairs; its type is its shape |
| Type errors | `error[type-mismatch]` (a tuple is not an array), `error[xtln-type]` (the file's type against the program's) |
| Data files | `.xtln`: X_eTaL values with comments, no code |
| The data command | `xetal data`, `--types`, `--json` |
| Other formats | `demos/xtln/roundtrip.xtl`: JSON, TOML, YAML and `.xtln`, untyped; `⎕L̲IST`{:.language-xetal} for a TOML list |
| Bringing data in | `"d:" d̲ata< "settings.xtln"`{:.language-xetal}, a prefix; `f̲ield<`{:.language-xetal} by name |
| Reading and writing | `⎕X̲GET`{:.language-xetal} with an example of the type; `⎕X̲PUT`{:.language-xetal} |
| A tool | `⎕ARGS`{:.language-xetal}, `⎕P̲ANIC`{:.language-xetal} and exit code 1, `m̲ember?`{:.language-xetal}, `c̲at`{:.language-xetal}, `#!` |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The finished tool

```xetal
⍝!/usr/bin/env xetal
⍝│ adduser.xtl NAME: add a user to settings.xtln, once.
file ← "settings.xtln"

⍝│ u:a_dd w: add the one user the words w name, unless already there.
ᵘa̲dd ← { w →
  1 ≠ t̲ally w ? ⎕P̲ANIC "adduser.xtl: give one name"
  users ← (file, "users") ⎕X̲GET 0 r̲eshape e̲nclose ""
  (f̲irst w) m̲ember? users ? ⎕P̲ANIC "adduser.xtl: already a user"
  _ ← file ⎕X̲PUT ("users", users c̲at w)
  "added " c̲at d̲isclose f̲irst w
}

ᵘa̲dd ⎕ARGS
```

To run it, copy the as-typed files: [adduser.xtl](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-17-tuples/adduser.xtl) and the data file it changes, [settings.xtln](https://github.com/softwarewrighter/X_eTaL-video/blob/main/lessons/al-17-tuples/settings.xtln). Then `xetal data --types settings.xtln` and `./adduser.xtl linus`.
