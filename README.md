# tandem

A single Hugo + Blowfish homepage with a Jellyfin movie card. No Jellyfin server or API is used. Pokémon 4Ever is the default visual placeholder, using the 75-minute runtime from the linked Wikipedia article. It has no media URLs, so both actions are unavailable.

## Edit the movie

Edit **`data/movies.yaml`**. It holds the title, runtime in minutes, poster path/alt text, and two independent URLs:

- `mediaURL`: the direct HTTP(S) media URL to copy into the existing standalone Syncplay + VLC setup.
- `downloadURL`: the URL used by an ordinary `<a download>` link.

An empty URL disables that action. Invalid non-HTTP(S) URLs fail the build. The site does not test remote availability, synchronize playback, launch applications, or contact a Jellyfin API. Watch together reveals a selectable URL and tries to copy it; the URL remains usable if clipboard access or JavaScript is unavailable.

For cross-origin downloads, the separate R2/Worker endpoint should return `Content-Disposition: attachment; filename="movie.mp4"`; browsers may ignore the HTML `download` attribute for another origin. No media is proxied through this site. Configured URLs are public in the generated HTML, so use public endpoints rather than secrets.

## Build and preview

Pinned versions: **Hugo extended 0.172.3** (`.hugo-version`) and **Blowfish v3.13.0** (`go.mod` / `go.sum`). Blowfish's supported Hugo range is 0.169.0–0.172.3. Go 1.23 or later is needed to fetch the module initially. No npm build is needed.

On Linux:

```sh
bash scripts/install-hugo.sh /tmp/tandem-tools
/tmp/tandem-tools/hugo server --baseURL http://localhost:1313/tandem/
```

Open `http://localhost:1313/tandem/`. On other systems, install the same pinned extended release from Hugo's official releases.

Production build, including the corresponding-source archive for the GPL-derived frontend:

```sh
/tmp/tandem-tools/hugo --gc --minify
HUGO_BIN=/tmp/tandem-tools/hugo bash scripts/package-source.sh
```

The canonical URL is **https://Hungr-yy.github.io/tandem/**. Hugo-generated and static asset paths retain `/tandem/`. Generated output is ignored in `public/`.

## Deploy

`.github/workflows/deploy.yml` is named **Deploy site** and runs **only** with `workflow_dispatch`. It installs the pinned Hugo version with checksum verification, builds the site and source archive, uploads `public/`, and deploys it through the `github-pages` environment. It does not run on pushes or pull requests.

Set the repository's Pages source to **GitHub Actions**. To publish a change, push the reviewed version, then manually run **Deploy site**.

## Decorative text art

The title uses self-hosted Cinzel Decorative Regular. The fixed background near the bottom cycles through 13 Pokémon text drawings supplied by the site owner. Movie cards can cover the artwork as the library grows; the art reserves no space in the grid. The classic beveled **next art** button stays above the cards and advances on click, with no autoplay. The first drawing remains visible without JavaScript.

The UTF-8 source files are `assets/text-art/art-01.txt` through `art-13.txt`; `data/ascii_scenes.json` controls the carousel. Each drawing uses a base `tone` and one `accent`, with `accents` listing `[row, start, end]` character ranges (zero-based, end exclusive). The `reference` links record the official Pokémon artwork used to check feature colours. Preserve the supplied Unicode characters, including Braille patterns, spacing, signatures and line breaks. Hugo wraps accented characters in escaped spans inside `<pre>` without changing the text. Each complete drawing scales to fit its background space without an art scrollbar. The decorative artwork is hidden from screen readers, while the button announces the selected drawing.

The original authors and sources were not specified. Provenance is recorded in `static/licenses/Pokemon-Text-Art.txt`; the artwork is excluded from the frontend code's GPL/MIT licenses.

## Reuse and licenses

The card/button/dark-theme styling adapts Jellyfin Web v10.10.7. This frontend's code is distributed under GPL-2.0; see `LICENSE` and `THIRD_PARTY_NOTICES.md` for exact upstream files, modifications and retained MIT dependency notices. The Pokémon poster is a separate copyrighted image, not GPL-licensed code; its source and rights notice are in `static/licenses/Pokemon-4Ever-poster.txt`.

The production build includes `source/tandem-source.tar.gz`, with the project source, build scripts, licenses and vendored Blowfish sources. It is also advertised in the HTML head. No editing instructions, attribution screen or additional application screens are rendered on the homepage.
