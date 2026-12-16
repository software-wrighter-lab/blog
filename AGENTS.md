# Blog working notes

## Layout part names (for tweak requests)

Semantic names + row/column grid. Tweak examples: "swap REEL and LINKS", "KEYS to r4 col-C", "P3.fig left instead of right".

### Named parts

Header:
- `TITLE` — post title
- `META` — date, abstract, series line

Hero region (top of post through intro):
- `TOC` — table of contents, far left (`nav.toc`, floats left ~280px)
- `STAMP` — block-print marker image (`.post-marker`)
- `INTRO` — short intro paragraphs
- `REEL` — primary capture / animation (the hero figure)
- `LINKS` — resource/links box (`.resource-box`, floats right, max-width 420px)
- `KEYS` — combined keys/wager aside (`.aside-box`, floats right 36%, clear:both)

Main region (pane sections, each `.text` / `.fig`):
- `P1`..`P4` — the face sections, staggered fig right/left/right/left, fig 60%
- `GRID` — side-by-side section: `GRID.thumbs` (10 labelled wide-view strips, one per stone, + CSS `:target` lightbox), `GRID.open` (that stone's wide row animating through its time axis); an `<hr>` before it ends the previous stagger section so it stays full width
- `TOUR` — drop-down montage + stone table
- `END` — closing/CTA

### Coordinate grid (current arrangement, Made Visible #4)

```
        col-L        col-C          col-R
r1      ──────────── TITLE ─────────────────
r2      ──────────── META ──────────────────
r3      TOC          STAMP      INTRO
r4      TOC          REEL       LINKS
r5      KEYS         (flow)     (flow)
r6      P1.text                 P1.fig
...staggered: P2 (fig left) → P3 (fig right) → P4 (fig left)
rN      GRID → TOUR → END
```

### Float mechanics that constrain the grid

- Auto-stagger JS wraps top-level h2 sections (`.stagger`, 660px) but **skips the first two h2 sections when `.toc`/`.resource-box` floats exist**; an h2 inside `<div class="clearfix" markdown="1">` escapes staggering. Avoid `overflow:hidden` wrapper divs (BFC narrows beside floats).
- A float placed after a clearfix div starts **below that div's bottom** (enclosed floats count) — put hero floats (REEL, LINKS) outside the intro clearfix div or they stack.
- Second/third left floats sit side by side (TOC → STAMP → REEL columns); floats cannot overlap, so widths must leave a gap. Hero row that fits: TOC 330 + REEL 32% (margin-box ends ~x820) + LINKS 330 (border-box, `table-layout: fixed` needed or the table's min-content keeps the box ~380px and it drops below REEL). Chrome needs ~20px slack — don't tune to the exact pixel.
- A clearfix div's `::after` clears ALL preceding floats in the BFC (TOC included), so its bottom sits below the TOC and any sibling float placed after it starts there. Don't wrap the lede in clearfix when REEL/LINKS follow it.
- Source order matters for co-floats: of two floats that must share a row, the first-placed one gets the row; place LINKS before REEL.
- `.aside-box` has `clear: both` by house design (never beside another box).
- `.aside-box` house margins assume a right float (`0.3em 0 1.2em 1.8em`); when KEYS is floated left, set `margin: 0.3em 1.8em 1.2em 0` inline or body text abuts it.
- The first flowing section after the hero (the overview clearfix div) needs `clear: both` or its text squeezes into the gap between REEL and LINKS.

## First-paragraph image (STAMP) rules

- **Never reuse a first-paragraph image.** Every post and every draft leads with its own `class="post-marker"` image; one that another post or draft already uses is off limits, even as a stand-in. `scripts/validate` errors on a duplicate across `_posts/` and `_drafts/` (one grandfathered pair, `block-graph.webp`).
- **Run the check before creating a draft and before publishing.** `scripts/validate` covers both: it reads `_drafts/` when present (the drafts branch) and `_posts/` always, and `scripts/publish` runs it again on main.
- **No unused image means Mike will supply one later.** Do not hunt for an unused block print to stand in. Instead generate a unique placeholder with `scripts/placeholder-marker <slug> <YYYY-MM-DD>`; it writes `assets/images/posts/placeholder-<slug>.webp`, a card that says it is temporary and names the planned post date, and the draft points at that. A placeholder in `_posts/` is a validate error, so it cannot ship by accident.
- **Light/dark marker pairs** (`theme-light-only` + `theme-dark-only`) are emitted as a pair by `abstracts.html` too; `scripts/check-thumbnails` fails if the abstracts card differs from the post's lead image. Run it after touching a marker or the abstracts template.

## Never commit or push conflict markers

- `scripts/check-conflict-markers` runs from `.githooks/pre-commit` and `.githooks/pre-push` (`git config core.hooksPath .githooks`, set once per clone) and from `scripts/validate`. Never bypass it with `--no-verify`; resolve the conflict.

## Editing published posts

- **Mark every correction or addition to a published post** with an editor's note at the end of the post: a `---` rule, then
  `<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. YYYY/MM/DD: summary of corrections/additions]</em></p>`.
  One note per edit date; a later edit adds its own line below the earlier ones, never rewrites them.
- The summary says what changed and why in one sentence or two (e.g. a renamed name in an example, a result updated from the repo).
- Link commits by short SHA on GitHub: the source-repo commit(s) that prompted the change
  (`<a href="https://github.com/softwarewrighter/REPO/commit/SHA">SHA</a>`), and the post's own history
  (`https://github.com/software-wrighter-lab/blog/commits/main/_posts/FILE.md`), since a commit cannot name its own SHA.
- `AGENTS.md` and other drafts-only files never go to main: commit the post edit on its own, so its cherry-pick is clean.
- Ship the edit the usual way: commit on `drafts`, cherry-pick into a `mktemp` worktree of `origin/main`, validate, push, merge back.

## Staggered sections by default

- Top-level `##` sections stagger left, center, right (60% wide; the first two skip it when a links box floats). That is the
  house layout: do not wrap a post's body in one `<div class="clearfix">`, which turns staggering off for every section.
- A gutter image in a staggered section goes in the empty side of the page: `<figure class="zoomable outdent-right">` in a
  `stagger-0` (left) section, `outdent-left` in a `stagger-2` (right) one (CSS in `assets/main.scss`; it falls back to full width
  under 900px). A `stagger-1` (center) section has no open side; put the figure in a neighboring section or reorder.
- Check the order with the preview (which section gets which `stagger-N`) before placing figures.
- A section can be pinned to a side so its figure has an open margin: put `{: .pos-left}`, `{: .pos-center}` or `{: .pos-right}`
  on the line after its `##` heading; the sections after it keep alternating from there. Keep neighbors alternating, and give a
  section with no gutter image the center.
- A long section can continue on the next side without a heading: wrap its later paragraphs in
  `<section class="stagger" markdown="1">` … `</section>`; the stagger script gives it the next position and the cycle goes on.

## Section separators between sections (standing rule)

- Every top-level `##` section after the first is preceded by the block-print rule (`block-hr-rule.webp`, light, with
  `block-hr-rule-dark.webp`, dark), in its centered `clear: both` div, as in recent posts. Never leave sections running on.
- `scripts/add-separators FILE...` inserts it (idempotent, skips code fences). `scripts/validate` errors on a missing one in
  every draft and every post dated 2026-12-16 or later; older posts are grandfathered.

## X_eTaL code: show it as rendered, not as typed

- When a post shows X_eTaL, it almost always wants the **as-rendered** form (what the video, the live demo and `xetal render`
  show: `M ← 2 3 r̲eshape r̲ange 6`, `'+ r̲/₂ M`, `10 × M`), color highlighted, not the typed ASCII (`M := 2 3 r_eshape r_ange 6`).
  The typed form appears only where the post is explicitly about typing it (a "type `:=` for `←`" note, a keyboard topic).
- Generate it with X_eTaL's own tool, never by hand: `bin/xetal render FILE` or `bin/xetal render -e 'EXPR'` (in a repo with a
  pinned `bin/xetal`, e.g. X_eTaL-video for a video post; else X_eTaL's `target/release/xetal`). A `# remark` renders as `⍝`, so
  a block can carry each result as `⍝ 6 15`; check every result by running the lines (`scripts/xt run FILE` in X_eTaL-video).
  `xetal fmt` is the canonical, fully parenthesized form, not what the video shows; don't use it for posts.
- Code blocks: put the rendered text in a ```` ```xetal ```` fence; `_plugins/rouge_xetal.rb` colors the drawn form with X_eTaL's
  palette (light and dark). Realign `⍝` columns after rendering: subscripts and underlines shorten names (`r_/_1` → `r̲/₁`).
- Inline snippets: `` `r̲ev₂ M`{:.language-xetal} ``; the same lexer colors them (`code.language-xetal` in `assets/main.scss`).
  Plain results (`5 7 9`, shapes) stay plain inline code.
- Array results: `xetal --box` (or `d̲isplay`) draws them boxed, as APL2 DISPLAY did (the video slides use this). Show a boxed
  result in a plain fence when the shape matters.
- Edit rendered text with UTF-8-safe tools: a Perl script needs `use utf8;` plus `-CSD`, or the combining underline and
  subscripts come out double-encoded.
