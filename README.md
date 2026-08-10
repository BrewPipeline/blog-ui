# blog-ui

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/rust-blog?referralCode=ajW30i&utm_medium=integration&utm_source=template&utm_campaign=generic)

Blog UI built with [Yew](https://yew.rs/) and WebAssembly, styled with Bootstrap.

![1](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/1.png)

## Features

- **Posts system** – page, list, create, edit, delete and publish
- **Authors system** – page, list and edit authors
- **Tags system** – create and manage tags
- **Comments system** – list, create and delete comments
- Minimal administration panel (roles, bans and access control)
- Authentication via Telegram, Yandex or internal accounts
- Server‑Side Rendering (SSR) for posts, authors and tags
- SEO‑friendly metadata for search and social networks
- Search across posts and authors
- Telegram notifications when a post is published
- Image mirroring and deployment helpers

## Getting started

### Prerequisites

- Rust with the `wasm32-unknown-unknown` target
  ```bash
  rustup target add wasm32-unknown-unknown
  ```
- [Trunk](https://trunkrs.dev/) for building and serving the app
  ```bash
  cargo install trunk
  ```
- Node 18+ to build the vendored assets, which Trunk then picks up
  ```bash
  npm install && npm run build
  ```

### Environment variables

The UI is configured through environment variables. Some of the most common ones are listed below:

| Variable | Description | Required? |
|---------|-------------|-----------|
| `YANDEX_CLIENT_ID` | OAuth identifier for Yandex authentication | Only with `yandex` feature |
| `API_URL` | Base URL of the backend API, e.g. `http://127.0.0.1:3000/api` | Yes (client) |
| `TELEGRAM_BOT_LOGIN` | Telegram bot login for notifications | Only with `telegram` feature |
| `TITLE` | Title of the blog | Yes |
| `DESCRIPTION` | Meta description for SEO | Yes |
| `KEYWORDS` | Comma‑separated keywords | No |
| `ACCORDION_JSON` | JSON definition for the landing page accordion | Yes |

See [`src/lib.rs`](src/lib.rs) for the full list and defaults.

### Development

Start a development server with live reloading:

```bash
trunk serve
```

### Production build

Generate optimized assets:

```bash
trunk build --release
```

### Running tests

Unit tests can be executed with:

```bash
cargo test
```

### Vendored assets

Everything Trunk serves lives in [`assets/`](assets): hand-written files at the
top (`index.css`, `favicon.ico`, `logo.svg`, the PWA icons, the `fonts/` and
`shapes/` directories), machine-written ones in `assets/generated/`, which is
gitignored as a whole. Nothing is loaded from a third-party origin: the Exo 2
subsets are served from `assets/fonts/` with the `@font-face` rules inlined in
`index.html`, and `assets/shapes/` holds the login-modal backgrounds.

Bootstrap and the icons are not pulled from a CDN either — they are built from
[`src-assets/`](src-assets), which is committed. So `assets/generated/` has to be
produced before Trunk runs: on a fresh checkout, and again after touching
anything in `src-assets/` or bumping a version in `package.json`.

```bash
npm install && npm run build
```

| Output | Source | Contents |
|--------|--------|----------|
| `assets/generated/bootstrap.css` | [`src-assets/bootstrap.scss`](src-assets/bootstrap.scss) | only the Bootstrap components the UI uses |
| `assets/generated/bootstrap.js` | [`src-assets/bootstrap.entry.js`](src-assets/bootstrap.entry.js) | Modal, Dropdown and Collapse only |
| `assets/generated/icons.css` | [`src-assets/icons.mjs`](src-assets/icons.mjs) | the `bi-*` icons referenced in `src/`, as masked SVG data URIs instead of the icon font |

Rerun the build after adding a component, a `bi-*` class, or bumping a version
in `package.json` — otherwise the new class silently has no styles.

## Related projects

- [Project board](https://github.com/orgs/brewpipeline/projects/3)
- [UI (current repository)](https://github.com/brewpipeline/blog-ui)
- [Server](https://github.com/brewpipeline/blog-server)
- [Notifications service](https://github.com/brewpipeline/BlogNotificationService)
- [Images processor](https://github.com/brewpipeline/images-processor-service)
- [Deployment scripts](https://github.com/brewpipeline/blog-deploy)

## Screenshots

![2](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/2.png)

![3](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/3.png)

![4](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/4.png)

![5](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/5.png)

![6](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/6.png)

![7](https://raw.githubusercontent.com/brewpipeline/blog-ui/main/images/7.png)

## License

This project is licensed under the [MIT License](LICENSE).

