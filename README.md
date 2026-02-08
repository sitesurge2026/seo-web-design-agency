# SiteSurge

Web design & SEO agency website. Structure and content based on [The Social Bay](https://thesocialbay.co.uk/). Built with HTML, CSS, and JavaScript.

## Contents

- **index.html** – Single-page site (hero, trusted by, case studies, about, features, hosting, FAQs, testimonials, CTA)
- **css/styles.css** – Black & emerald green theme, responsive layout
- **js/main.js** – Mobile nav, FAQ accordion, smooth scroll
- **assets/logo.png** – SiteSurge logo

## Run locally

```bash
python3 -m http.server 9000
```

Then open http://localhost:9000

## Push to GitHub (Site Surge repo)

### Using a different GitHub account

1. **Log into the other account**  
   In your browser, sign in to the GitHub account you want to use (or open an incognito/private window and sign in there).

2. **Create the repo on that account**  
   Go to [github.com/new](https://github.com/new) and create a repository named **Site-Surge**.  
   Leave “Add a README”, “.gitignore”, and “License” unchecked.

3. **Use a Personal Access Token (recommended for HTTPS)**  
   - On that account: **Settings → Developer settings → Personal access tokens → Tokens (classic)**.  
   - Generate a new token with at least the **repo** scope.  
   - Copy the token and keep it somewhere safe (GitHub won’t show it again).

4. **Add the remote and push**  
   In Terminal, from this project folder:

   ```bash
   cd "/Users/rizwansabeer/Desktop/Cursor Projects/seo-web-design-agency"
   ```

   If you already added `origin` before, remove it:

   ```bash
   git remote remove origin
   ```

   Add the repo on your **other** account (replace `OTHER_ACCOUNT_USERNAME` with that account’s username):

   ```bash
   git remote add origin https://github.com/OTHER_ACCOUNT_USERNAME/Site-Surge.git
   git branch -M main
   git push -u origin main
   ```

   When Git asks for a password, **paste the Personal Access Token** (not the account password).  
   Your username is the **other account’s** GitHub username.

5. **Optional: SSH for the other account**  
   If that account uses its own SSH key:
   - Add the key to that GitHub account (**Settings → SSH and GPG keys**).  
   - Use the SSH URL when adding the remote:

   ```bash
   git remote add origin git@github.com:OTHER_ACCOUNT_USERNAME/Site-Surge.git
   git push -u origin main
   ```

   To use a specific SSH key for that host, configure `~/.ssh/config` (e.g. different `Host` and `IdentityFile` for that account).
