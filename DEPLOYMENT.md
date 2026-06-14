# GitHub Pages Deployment Guide

Deploy the Flutter web portfolio automatically on every push to `main`.

**Live URL format (project site):**

```
https://<github-username>.github.io/page_adham/
```

Replace `page_adham` with your actual repository name.

---

## Quick start (5 minutes)

### 1. Create the GitHub repository

1. Go to [github.com/new](https://github.com/new)
2. Repository name: `page_adham` (or any name you prefer)
3. Visibility: **Public** (required for free GitHub Pages on personal accounts)
4. Do **not** initialize with README if you're pushing an existing project
5. Click **Create repository**

### 2. Push your code

From the project root:

```bash
git init
git add .
git commit -m "Initial commit — Flutter portfolio"
git branch -M main
git remote add origin https://github.com/<your-username>/page_adham.git
git push -u origin main
```

### 3. Enable GitHub Pages (one-time)

1. Open your repo on GitHub
2. Go to **Settings → Pages**
3. Under **Build and deployment → Source**, select **GitHub Actions**
4. Save — no branch selection needed; the workflow handles everything

### 4. Wait for the workflow

1. Go to **Actions** tab
2. Watch **Deploy to GitHub Pages** complete (usually 2–4 minutes)
3. Visit `https://<your-username>.github.io/page_adham/`

Every future push to `main` redeploys automatically.

---

## How it works

The workflow at `.github/workflows/deploy.yml`:

| Step | What it does |
|------|----------------|
| Checkout | Pulls latest code |
| Setup Flutter | Installs stable Flutter with caching |
| Analyze | Runs `flutter analyze` |
| Build | `flutter build web --base-href "/<repo-name>/"` |
| Prepare | Adds `.nojekyll` and `404.html` for GitHub Pages |
| Deploy | Publishes `build/web` via GitHub Pages |

### Base href (critical)

GitHub Pages project sites are served from a subpath:

```
https://username.github.io/REPO_NAME/
                          ^^^^^^^^^ subpath
```

Flutter must know this subpath so assets and routing resolve correctly.

**In CI (automatic):**

```yaml
BASE_HREF: /${{ github.event.repository.name }}/
```

The workflow reads your repository name — no manual edit needed when you rename the repo.

**Locally (manual build):**

```bash
# Option A — helper script (uses folder name)
chmod +x scripts/build_web.sh
./scripts/build_web.sh

# Option B — explicit repo name
./scripts/build_web.sh my-portfolio

# Option C — raw flutter command
flutter build web --release --base-href "/page_adham/" --no-wasm-dry-run --tree-shake-icons
```

Configuration reference: `deployment.config.json`

---

## Manual deploy (without Actions)

If you prefer not to use GitHub Actions:

```bash
./scripts/build_web.sh
```

Then push `build/web` contents to a `gh-pages` branch:

```bash
cd build/web
git init
git add .
git commit -m "Deploy"
git branch -M gh-pages
git remote add origin https://github.com/<user>/page_adham.git
git push -f origin gh-pages
```

In **Settings → Pages**, set source to **Deploy from branch → gh-pages → / (root)**.

---

## Custom domain (optional)

1. Add a `CNAME` file to `web/` with your domain (e.g. `adhamalashi.com`)
2. Flutter copies it into `build/web` on build
3. In **Settings → Pages → Custom domain**, enter the same domain
4. Update DNS at your registrar (A records or CNAME to GitHub)
5. Rebuild — for custom domains at root, change base href to `/`:

```bash
flutter build web --release --base-href "/" --no-wasm-dry-run --tree-shake-icons
```

Update the workflow `BASE_HREF` env to `/` if using a custom apex domain.

---

## Troubleshooting

### Blank white page

- **Cause:** Wrong `base-href`
- **Fix:** Rebuild with `--base-href "/<exact-repo-name>/"` (trailing slash required)
- Verify in browser DevTools → Network that assets load from `/page_adham/` not `/`

### 404 on refresh

- **Cause:** GitHub Pages has no SPA fallback
- **Fix:** Workflow already copies `index.html` → `404.html`. Re-run deploy.

### Workflow fails at "Deploy"

- **Cause:** Pages not set to **GitHub Actions** source
- **Fix:** Settings → Pages → Source → **GitHub Actions**

### Workflow fails at "Build"

- Run locally first:

```bash
flutter pub get
flutter analyze
./scripts/build_web.sh
```

Fix any analyzer errors, commit, and push.

### Assets or fonts missing

- Confirm `pubspec.yaml` lists all asset folders under `flutter: assets:`
- Rebuild with `--tree-shake-icons` (already in workflow)

### Permission denied (deploy job)

- Repo must have **Pages** enabled
- For org repos, an admin may need to approve the `github-pages` environment

---

## Verify deployment

```bash
# After push, check workflow status
gh run list --workflow=deploy.yml

# Open the live site
gh browse --repo <user>/page_adham
```

Or visit **Actions → Deploy to GitHub Pages → latest run → Environment URL**.

---

## File checklist

| File | Purpose |
|------|---------|
| `.github/workflows/deploy.yml` | CI/CD pipeline |
| `deployment.config.json` | Base href & URL reference |
| `scripts/build_web.sh` | Local production build |
| `web/index.html` | Contains `<base href="$FLUTTER_BASE_HREF">` |
| `DEPLOYMENT.md` | This guide |

---

## Updating the live site

```bash
git add .
git commit -m "Update portfolio content"
git push origin main
```

Deployment starts automatically. No manual steps required.
