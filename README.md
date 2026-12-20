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

## Decorative ASCII

The title is plain text in the site's existing font stack. The coloured background scenes at the bottom use signed, classic Pikachu, Eevee and Meowth ASCII drawings by Joan G. Stark, placed in simple Kanto settings. The classic beveled **next art** button cycles through them on click, with no autoplay. The first scene remains visible without JavaScript.

The scene files live in `assets/ascii/` and contain only printable ASCII characters and line breaks. `data/ascii_scenes.json` sets their order, names and colour regions. Hugo wraps escaped text runs in coloured spans inside `<pre>`; no image or canvas is used. The artwork is hidden from screen readers, while the button announces the newly selected scene. Each complete scene fits narrow screens.

Artist sources and personal-use terms are preserved in `static/licenses/Pokemon-ASCII.txt`. Keep the `jgs` signatures when editing the scenes.

## Reuse and licenses

The card/button/dark-theme styling adapts Jellyfin Web v10.10.7. This frontend's code is distributed under GPL-2.0; see `LICENSE` and `THIRD_PARTY_NOTICES.md` for exact upstream files, modifications and retained MIT dependency notices. The Pokémon poster is a separate copyrighted image, not GPL-licensed code; its source and rights notice are in `static/licenses/Pokemon-4Ever-poster.txt`.

The production build includes `source/tandem-source.tar.gz`, with the project source, build scripts, licenses and vendored Blowfish sources. It is also advertised in the HTML head. No editing instructions, attribution screen or additional application screens are rendered on the homepage.
