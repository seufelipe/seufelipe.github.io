# seufelipe.me

Felipe Coelho Kussik's personal site: Jekyll, on GitHub Pages. This repo is public, so keep private details out of every file, this one included.

## Direction
- A very personal home more than a portfolio. It should answer: "I like this CV, would I want to spend time working with Felipe?"
- The career arc and the changes along the way matter more than any one project. Framing is end to end; case studies support the story.
- "Prof. Dr." style: a plain, hand-made homepage. Must not look overdesigned.
- No quotes or testimonials from anyone. No mention of availability.
- Link only to live websites, and check a link before adding it.
- Felipe designs (font, size, spacing); Claude implements. The font is Vollkorn (free, SIL OFL): regular, italic and ExtraBold, at 16px.

## Hard requirements
- Accessible: text at WCAG AA contrast, also over the background texture. Images need alt text; decorative arrows stay hidden from screen readers.
- Very fast: CSS inlined, WebP images, no JavaScript.
- Works on mobile.
- Dark mode follows the system setting only, no toggle.

## How it's built
- `_data/tokens.json`: design tokens in the W3C (DTCG) style. `_includes/tokens.css` turns them into CSS variables. Pages and components read semantic tokens only; dark values live in `$extensions`.
- `_includes/site.css`: all styles, no raw colours.
- `index.html`: home. `_data/timeline.yml`: the jobs on it. `_data/links.yml`: the links list.
- `_projects/*.md`: case studies. Each sets `featured_alt` and gallery `alts`. Links are the same blue everywhere, with no per-project colours.
- `_includes/video.html`: silent videos in galleries (use an `.mp4` path). They never autoplay. Each needs a still at `images/opt/<name>-poster.webp`. The GIF originals stay in the repo but are not published.
- `fonts/`: Vollkorn, cut down to Latin. Keep `OFL.txt` and `Fontlog.txt` with the files; `Fontlog.txt` has the command that made them.
- `_includes/image.html`, `_data/images.json`, `images/opt/`: responsive images. After adding an image, run `scripts/optimise-images.sh`.

## Build and preview
github-pages does not support Ruby 4, so use Ruby 3.3 and a UTF-8 locale:

```bash
export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 PATH=$HOME/.gem/ruby/3.3.0/bin:/opt/homebrew/opt/ruby@3.3/bin:$PATH && bundle exec jekyll build
```

The preview server is "site" in `.claude/launch.json` (port 4001). The preview pane often shows a stale page; add `?v=N` to the URL.

Liquid 4 quirks: no `remove_last`; `}` can't appear inside `{{ }}`, so assign it first; include params can't take brackets, so assign first.

## Copy
- Facts must match Felipe's CV. Never guess dates, numbers, roles or superlatives: research (GitHub repos, Wayback Machine), then confirm with Felipe.
- Medit: Felipe inherited designs from an agency. Never "0 to 1" or "from scratch".
- "Sole designer" is true of Medit only.
- Vandy's original personas were made by an agency, not by Felipe.
- Voice: plain, friendly, short sentences, first person. Specific and slightly unexpected details, one light touch at a time. Credit other people; say "we" for shared work. Prose over bullets, no hype, no em-dashes, no buzzwords.
- "Brasil" with an s. "Generalist" is fine here (it isn't on the CV).

## Working together
- Felipe edits files between turns. Run `git diff` before committing, and mention Felipe's edits.
- Commit only when asked. `master` is the live site: never merge or push without a clear yes.
