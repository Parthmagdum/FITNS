# The FITNS website

This folder is [fitns.exosynk.com](https://fitns.exosynk.com): plain HTML,
CSS and a little JavaScript. No framework, nothing to install.

## Look at it

From the top of the repository:

```sh
sh website/build.sh
python3 -m http.server -d build/site
```

Then open <http://localhost:8000>.

## Change it

- `index.html`, `styles.css` and `site.js` are the home page. Edit them as
  they are.
- `exercises.html`, `foods.html`, `privacy.html` and `live.js` are written
  from the app, so don't edit them. Change the app (or `src/build.dart`, for
  how a page looks) and run `dart run website/src/build.dart`. A test tells
  you when they no longer match.
- `live.js` is the app's own "log anything" and coach code, compiled for the
  browser from `src/live.dart`.
- `sw.js` keeps a copy of the site for offline. Added or removed a file?
  Change the list in there, and raise the number in `NAME`.
- Browsers keep pictures, photos and fonts for a week (`vercel.json`). Changed
  a picture? Give it a new name, or people who were here before see the old
  one.
- The home page asks GitHub which FITNS and CONECTR are out, so its words
  about versions change by themselves after a release.

The screens in `img/` are from the real app. The drawings are the ones in
`tool/art/` and `src/art/`, printed in black and orange by
`src/art/halftone.py`.

## Publish it

The site is the `fitns` project on Vercel, and `vercel.json` at the top of
the repository tells Vercel how to build it. Two ways:

- **By itself, on every push to main:** in Vercel, open the `fitns` project,
  then Settings, Git, and connect this repository. Once is enough.
- **By hand:** from the top of the repository, `npx vercel link` the first
  time (pick `fitns`), then `npx vercel --prod`.
