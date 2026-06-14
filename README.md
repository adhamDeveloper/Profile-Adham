# Adham Alashi — Personal Portfolio

Ultra-premium personal portfolio built with **Flutter Web**, featuring a dark luxury theme, glassmorphism, smooth animations, and production-ready architecture.

![Flutter](https://img.shields.io/badge/Flutter-3.12+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.12+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## Live Demo

**https://adhamalashi.github.io/page_adham/** (after deployment)

Full setup: **[DEPLOYMENT.md](DEPLOYMENT.md)**

## Features

- **Curated sections**: Hero, About, Tech Stack, Projects, Experience, Services, Testimonials, Contact, Footer
- **Apple-inspired design** — true black, system typography, generous whitespace
- **Fully responsive** — Mobile, Tablet, Desktop breakpoints
- **Clean Architecture** with domain models, repositories, and presentation layers
- **Scroll reveal animations** with premium easing curves
- **Sticky navbar** with scroll progress indicator
- **Project filtering** by category
- **Animated counters** for statistics
- **Contact form** integrated with EmailJS
- **SEO optimized** — meta tags, OpenGraph, minimal loading screen
- **Accessibility** — semantics, keyboard navigation, focus traversal
- **Analytics ready** — stub service + GA4 snippet in `index.html`

## Tech Stack

| Category | Packages |
|----------|----------|
| Routing | `go_router` |
| UI | Material 3, custom luxury surfaces |
| Web | `url_launcher`, `visibility_detector` |
| Contact | `http` (EmailJS API) |

## Project Structure

```
lib/
├── core/
│   ├── constants/       # App constants, section IDs
│   ├── router/          # go_router configuration
│   ├── services/        # Email, Analytics
│   ├── utils/           # Responsive, scroll helpers
│   └── app_state.dart   # Theme notifier
├── features/
│   └── portfolio/
│       ├── data/        # Repository
│       ├── domain/      # Models
│       └── presentation/# Portfolio page
├── sections/            # All page sections
├── theme/               # Colors, typography, theme
└── widgets/             # Reusable UI components
assets/
├── images/
└── icons/
```

## Getting Started

### Prerequisites

- Flutter SDK (latest stable, 3.12+)
- Chrome (for web development)

### Install & Run

```bash
flutter pub get
flutter run -d chrome
```

### Build for Web

```bash
chmod +x scripts/build_web.sh
./scripts/build_web.sh
```

Or manually:

```bash
flutter build web --release --base-href "/page_adham/" --no-wasm-dry-run --tree-shake-icons
```

> `base-href` must match your GitHub repository name. See [DEPLOYMENT.md](DEPLOYMENT.md).

Output is in `build/web/`.

## Configuration

### Personal Info

Edit `lib/core/constants/app_constants.dart`:

```dart
static const String email = 'adhammheeb99@gmail.com';
static const String githubUrl = 'https://github.com/adhamDeveloper';
static const String linkedInUrl = 'https://www.linkedin.com/in/adham-alashi/';
static const String khamsatUrl = 'https://khamsat.com/user/adham_alashi';
static const String mostaqlUrl = 'https://mostaql.com/u/Adham_Al_Ashi';
```

### EmailJS Setup

1. Create an account at [emailjs.com](https://www.emailjs.com/)
2. Create a service, template, and get your public key
3. Update constants in `app_constants.dart`:

```dart
static const String emailJsServiceId = 'service_xxxxx';
static const String emailJsTemplateId = 'template_xxxxx';
static const String emailJsPublicKey = 'your_public_key';
```

### Analytics

Uncomment the Google Analytics block in `web/index.html` and set your tracking ID.

Enable the service in `main.dart`:

```dart
AnalyticsService.instance.initialize(enabled: true);
```

### Projects

Update project data in `lib/features/portfolio/data/repositories/portfolio_repository.dart`.

## Deployment

### GitHub Pages (Automated — recommended)

Push to `main` and GitHub Actions deploys automatically.

**One-time setup:**

1. Create a public GitHub repo (e.g. `page_adham`)
2. Push this project to `main`
3. **Settings → Pages → Source** → select **GitHub Actions**

See **[DEPLOYMENT.md](DEPLOYMENT.md)** for the complete guide, troubleshooting, and custom domain setup.

### Other Hosts

The `build/web` folder can be deployed to Firebase Hosting, Netlify, or Vercel.

## Performance Tips

- Uses `flutter build web --release` with tree-shaking
- Lazy section rendering via scroll visibility detection
- SVG assets for lightweight placeholders
- HTML loading screen for perceived performance

## License

MIT — feel free to use this as a template for your own portfolio.

---

Built with ❤️ and Flutter by **Adham Alashi**
