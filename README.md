# Jianjie Shi's personal homepage

Academic website built with Jekyll and the AcademicPages theme, hosted at
https://jianjie-shi.github.io/.

## Content

- `_pages/about.md`: personal introduction and research interests.
- `_publications/`: the two published articles, their abstracts, and DOI links.
- `_pages/working-papers.md` and `_data/working_papers.yml`: working papers and submission statuses from the November 2026 CV.
- `_pages/zh/`: Chinese versions of the six main pages.
- `_pages/talks.md`: conference presentations from the latest CV.
- `_data/teaching.yml`: bilingual teaching experience, shared by both teaching pages.
- `_data/cv.yml`: bilingual appointments and education, shared by both CV pages.
- `_includes/publication-list.html`: compact publication listings; full abstracts and citations remain on each paper's page.
- `files/Jianjie_Shi_CV.pdf`: the full CV (November 2026).
- `_config.yml`: profile, contact details, and site metadata.
- `_data/navigation.yml`: English and Chinese navigation.

Template posts, publications, talks, teaching records, portfolio entries, demo
pages, comments, and sample PDFs have been removed. Unused template sections are
not published. Shared theme layouts and assets are retained for future additions.

## Updating the CV

Replace `files/Jianjie_Shi_CV.pdf` with the latest PDF using the same filename.
Update the date in `_includes/cv-overview.html` and overview in `_data/cv.yml`. When your appointment or contact
details change, also update `_pages/about.md` and `_config.yml`.

## Local preview

To install preview dependencies inside the ignored `local/` directory:

```sh
./scripts/setup-preview.sh
./scripts/preview.sh
```

The preview Gemfile pins the renderer and active plugins to the versions listed
by [GitHub Pages](https://pages.github.com/versions/), avoiding unrelated theme
and plugin dependencies. The original deployment Gemfile remains available.

The preview script uses project-local gems from `local/gems` when installed,
otherwise your standard Bundler environment. The machine-specific package mirror
configuration and cached dependencies live under ignored `local/`. The setup
script uses the [USTC RubyGems mirror](https://mirrors.ustc.edu.cn/help/rubygems.html)
and selects a matching installed macOS SDK when Apple Ruby needs it. To choose
another source, set `PREVIEW_GEM_MIRROR`. No global Ruby or SDK settings are changed; the Gemfile
continues to use the official RubyGems source.

Open http://127.0.0.1:4000/ for English or http://127.0.0.1:4000/zh/ for Chinese. To verify a production build:

```sh
./scripts/preview.sh build
```

The preview uses polling to detect file changes reliably on this Mac. Refresh the
browser after a successful rebuild to view your edits.

## Publishing

The existing repository uses the `master` branch. After reviewing changes, merge
or push them to the branch configured in GitHub Settings → Pages and check the
Pages deployment result. Keep the existing GitHub Pages hosting configuration.

## Theme credits

Based on [AcademicPages](https://github.com/academicpages/academicpages.github.io),
a fork of [Minimal Mistakes](https://github.com/mmistakes/minimal-mistakes).
The original theme's MIT license is preserved in `LICENSE`.

## Languages and working papers

English is the default. Each main page has a corresponding Chinese page under
`/zh/` and a language switch that keeps the current section. Update both versions
when changing prose. Publication metadata and working-paper titles are shared.
Working-paper submission statuses are maintained independently of the PDF. SSRN
links are included only for confirmed versions; SSRN titles may differ slightly
from the CV title. The full CV remains the original English PDF. No personal photograph is required;
the existing neutral placeholder is retained.
