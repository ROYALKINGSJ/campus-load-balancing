# Publish this guide and add the campus card

## 1. Create the guide repository

On your GitHub account **royalkingsj**, create a public repository named:

**campus-load-balancing**

Unzip the supplied project, then upload the **contents inside** `campus-load-balancing/` into the repository root. Do not upload only the ZIP, and do not put the whole project inside an extra nested folder. `README.md` must be at the root so GitHub displays the guide immediately.

You do not need GitHub Pages, a backend, an API key or a build step. The card links directly to the repository and its README.

The final address should be:

https://github.com/royalkingsj/campus-load-balancing

## 2. Add one card to Universal-Search

In your existing **Universal-Search** repository, add:

**`links/campus-load-balancing/resource.json`**

Use the contents of this project's **`site-card/resource.json`**. The filename is singular **resource.json**, matching your existing attendance card. Do not replace the attendance card or an entire resource list.

The card uses your existing `Development` category, `code` icon and `purple` color, avoiding the need to add a new category or icon renderer. It has order 4. Change those only if your site's schema supports the new values.

If you use a different GitHub username or repository name, update the card's `url` to match before publishing.

Commit the card through your normal site workflow. If the site does not update, check the existing GitHub Actions/deployment and its resource-generation instructions; this project does not replace your website build configuration.

## Included files

| File | Purpose |
| --- | --- |
| `README.md` | Student-facing setup guide for all three operating systems |
| `macos/Start-NetMerge.command` | Optional portable Mac menu-bar launcher |
| `macos/README.md` | Setup, movement and removal for that launcher |
| `site-card/resource.json` | Card to copy into Universal-Search |
| `UPLOAD.md` | These publishing instructions |
| `LICENSE` | License for this guide and original launcher |
| `.gitignore` | Excludes downloaded apps, logs and runtime state when using Git |

Do not upload phone/network logs or upstream executables. Download software from the official links instead.
