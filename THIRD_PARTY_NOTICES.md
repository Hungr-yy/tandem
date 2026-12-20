# Third-party notices

## Jellyfin Web

This frontend adapts card, button and dark-theme presentation from **Jellyfin Web v10.10.7**, commit **f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68**:

- [card.scss](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/components/cardbuilder/card.scss): portrait proportions, card/image container treatment, shadows, spacing and text hierarchy.
- [cardBuilder.js](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/components/cardbuilder/cardBuilder.js): reference for the card's DOM structure and runtime metadata. No Jellyfin JavaScript runtime is included.
- [dark/theme.css](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/themes/dark/theme.css): background, text and action colors.
- [emby-button.scss](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/elements/emby-button/emby-button.scss): action-button presentation.
- [emby-input.scss](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/elements/emby-input/emby-input.scss): the selectable media URL field.
- [fonts.noto.scss](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/styles/fonts.noto.scss) and [site.scss](https://github.com/jellyfin/jellyfin-web/blob/f4b8aa0ed4c5b571a3a6cc3bb027bb8ecebe5b68/src/styles/site.scss): font stack and line height. No font binaries are copied from Jellyfin.

Jellyfin Web is licensed under the GNU General Public License, version 2. The unchanged full license is in `LICENSE` and `static/licenses/Jellyfin-GPL-2.0.txt`. The upstream files inspected do not contain additional file-level copyright notices; Jellyfin contributors retain their rights in the upstream work.

Changes made for Tandem on **2026-12-20**: extract only the small homepage's card/button styles, render the card through Hugo, replace server-driven data with local YAML, use an ordinary poster image, retain Jellyfin's title/runtime treatment with accessible keyboard focus, and replace Jellyfin playback actions with a URL disclosure/copy action and a normal download link. Unused navigation, playback, server/API, TV controls and extra screens are omitted. Adapted styles are in `assets/css/custom.css`; card markup is in `layouts/partials/movie-card.html`.

The corresponding source is shipped at `source/tandem-source.tar.gz` by the build workflow. It includes the preferred source files, build scripts and pinned/vendored theme, so the rendered frontend can be rebuilt. This repository's frontend source is GPL-2.0; the compatible MIT notices below continue to apply to their respective third-party portions.

## Blowfish

**Blowfish v3.13.0**, https://github.com/nunocoracao/blowfish/tree/v3.13.0 — MIT.

Copyright (c) 2022 Nuno Coração (https://nunocoracao.com).

The theme is imported as a pinned Hugo module. Its base layout, head, compiled CSS and theme utilities are used; local partials supply the card and remove the header/footer. The unchanged full notice is distributed as `static/licenses/Blowfish-MIT.txt`.

## CSS included by Blowfish

- **Tailwind CSS 4.3.5**, **@tailwindcss/typography 0.5.20**, **@tailwindcss/forms 0.5.11** — MIT, Copyright (c) Tailwind Labs, Inc. The three original license texts are identical and retained in `static/licenses/Tailwind-MIT.txt`.
- **tailwind-scrollbar 4.0.2** — MIT. Its notice is conservatively retained for the theme's scrollbar CSS, in `static/licenses/Tailwind-Scrollbar-MIT.txt`.
- **hugo-admonitions** — MIT. Blowfish's source attributes its incorporated admonition stylesheet to **Copyright (c) 2024 KKKZOZ**. The original upstream license names **Copyright (c) 2024 oreo-dtx-lab** and is retained verbatim in `static/licenses/Admonitions-MIT.txt`; [license source](https://github.com/KKKZOZ/hugo-admonitions/blob/d293a17a8c4144afbf2e1fb1a5cb5a063c5e6d94/LICENSE).

These notices are also copied into the generated site. No KaTeX, Mermaid, Chart.js, Fuse, image-zoom or Jellyfin client library is loaded by this homepage.

## Cinzel Decorative

The title uses **Cinzel Decorative Regular 400**, font version 1.002, copyright 2012 Natanael Gama. The unmodified [Google Fonts Latin WOFF2](https://fonts.gstatic.com/s/cinzeldecorative/v19/daaCSScvJGqLYhG8nNt8KPPswUAPni7TTMw.woff2) is self-hosted at `static/fonts/cinzel-decorative-latin.woff2`. It is licensed under the SIL Open Font License 1.1, with the reserved font name “Cinzel”; the complete [upstream license](https://github.com/google/fonts/blob/5d2cc6c36247e1cc7077899a7f12eb92471a7d00/ofl/cinzeldecorative/OFL.txt) is retained in `static/licenses/Cinzel-Decorative-OFL.txt`.

## DejaVu Sans

`static/fonts/pokemon-braille.woff2` is a subset of [DejaVu Sans](https://dejavu-fonts.github.io/) containing the Unicode Braille range U+2800–U+28FF. It provides consistent fixed-width Braille glyphs across browsers without substituting any artwork characters. The upstream font copyright and license notices are retained in [static/licenses/DejaVu-Fonts.txt](static/licenses/DejaVu-Fonts.txt).

## Pokémon text art

The 13 drawings in `assets/text-art/art-01.txt` through `art-13.txt` were supplied directly by the site owner. Their original authors and source URLs were not specified. The supplied Unicode characters, spacing, signatures and line breaks are retained; CSS adds colour without changing the source text.

Pokémon characters belong to their respective rights holders. The text artwork is **excluded from the code's GPL/MIT licenses**; no independent artwork reuse license was supplied or is granted by this repository. The provenance notice is also distributed in `static/licenses/Pokemon-Text-Art.txt`.

## Pokémon 4Ever poster

`static/images/pokemon-4ever.jpg` is the low-resolution Japanese theatrical poster from [Wikipedia's file page](https://en.wikipedia.org/wiki/File:Pokemon-4ever-poster.jpg), used to identify the user-requested real-film placeholder. The poster is copyrighted, non-free artwork and is **excluded from this frontend's GPL and MIT licenses**. Its source and rights notice are retained in `static/licenses/Pokemon-4Ever-poster.txt`. No movie media file or playback/download URL is included.
