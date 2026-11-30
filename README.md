# Smart Scriptolog Platform (Umbrella Repository)

Container repository uniting the three public **Smart Scriptolog** repositories as Git submodules:

| Submodule | Purpose | Branching |
|---|---|---|
| `landing/` | Main multilingual website (`https://s-script.site`, Next.js 15 + React 19) | `main` (prod), `dev` (staging preview), `feat/*` |
| `admin/` | Dedicated Sanity Studio admin panel tailored to Roman Slepintsev | `main` (prod), `dev` (staging), `feat/*` |
| `course/` | Courses platform (reserved for Phase 5) | `main`, `dev` |

## Connecting GitHub Remotes (Manual)
After creating the 4 empty public repositories on GitHub (`smart-scriptolog`, `smart-scriptolog-landing`, `smart-scriptolog-admin`, `smart-scriptolog-course`), bind each submodule and the umbrella repo directly via standard Git commands:

```bash
# 1. Push each submodule to its own GitHub repository
cd landing && git remote add origin https://github.com/<user>/smart-scriptolog-landing.git && git push -u origin main dev --tags
cd ../admin && git remote add origin https://github.com/<user>/smart-scriptolog-admin.git && git push -u origin main dev --tags
cd ../course && git remote add origin https://github.com/<user>/smart-scriptolog-course.git && git push -u origin main dev --tags

# 2. Point .gitmodules to the GitHub URLs and push the umbrella repository
cd ..
git config -f .gitmodules submodule.landing.url https://github.com/<user>/smart-scriptolog-landing.git
git config -f .gitmodules submodule.admin.url https://github.com/<user>/smart-scriptolog-admin.git
git config -f .gitmodules submodule.course.url https://github.com/<user>/smart-scriptolog-course.git
git submodule sync --recursive
git add .gitmodules && git commit -m "chore: bind GitHub submodule URLs"
git remote add origin https://github.com/<user>/smart-scriptolog.git
git push -u origin main dev --tags
```

## Cloning with Submodules
```bash
git clone --recurse-submodules https://github.com/<github-username>/smart-scriptolog.git
```

## Versioning & Release Flow
- Develop features on `feat/*` branches from `dev`.
- Merge into `dev` → Vercel builds a **non-indexed, access-controlled preview deployment** for review.
- Merge approved changes `dev` → `main`, tag (`v1.0.0`, `v1.1.0`), and update the submodule pointer in this umbrella repo.

## License
**All Rights Reserved (Proprietary / View-Only).**  
This repository is publicly viewable for inspection and portfolio purposes only. Copying, modifying, deploying, redistributing, or using the code, design, or assets for AI/ML training without prior written permission is strictly prohibited. See [LICENSE](./LICENSE) for full terms.
