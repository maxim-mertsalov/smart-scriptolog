# Smart Scriptolog Platform (Umbrella Repository)

Container repository uniting the three public **Smart Scriptolog** repositories as Git submodules:

| Submodule | Purpose | Branching |
|---|---|---|
| `landing/` | Main multilingual website (`https://s-script.site`, Next.js 15 + React 19) | `main` (prod), `dev` (staging preview), `feat/*` |
| `admin/` | Dedicated Sanity Studio admin panel tailored to Roman Slepintsev | `main` (prod), `dev` (staging), `feat/*` |
| `course/` | Courses platform (reserved for Phase 5) | `main`, `dev` |

## Connecting GitHub Remotes
After creating the 4 empty public repositories on GitHub, run:
```bash
chmod +x scripts/connect-remotes.sh
./scripts/connect-remotes.sh <github-username>
```
This configures `origin` in all 4 repos and updates `.gitmodules` to HTTPS GitHub URLs.

## Cloning with Submodules
```bash
git clone --recurse-submodules https://github.com/<github-username>/smart-scriptolog.git
```

## Versioning & Release Flow
- Develop features on `feat/*` branches from `dev`.
- Merge into `dev` → Vercel builds a **non-indexed, access-controlled preview deployment** for review.
- Merge approved changes `dev` → `main`, tag (`v1.0.0`, `v1.1.0`), and update the submodule pointer in this umbrella repo.
