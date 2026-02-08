# Create an authentication key for a different GitHub account

Use one of these methods to authenticate Git/Cursor with a **second** GitHub account.

---

## Option A: Personal Access Token (PAT) – recommended for HTTPS

Use this when you push via `https://github.com/...` or when Git asks for a password.

### 1. Create the token on the **other** GitHub account

1. Log in to GitHub in your browser as the **other** account.
2. Go to **Settings** → **Developer settings** → **Personal access tokens** → **Tokens (classic)**  
   Or open: **https://github.com/settings/tokens**
3. Click **Generate new token** → **Generate new token (classic)**.
4. Give it a name (e.g. `Cursor / Mac – other account`).
5. Choose an expiration (e.g. 90 days, or No expiration if you’re okay with that).
6. Select scopes you need:
   - **repo** – full control of private repos (push, pull, clone).
   - **workflow** – if you use GitHub Actions.
7. Click **Generate token**.
8. **Copy the token immediately** – GitHub only shows it once. Store it somewhere safe (e.g. password manager).

### 2. Use the token when Git asks for a password

- When you `git push` (or clone/pull a private repo) and Git asks for a password, use:
  - **Username:** your other account’s GitHub username  
  - **Password:** paste the **Personal Access Token** (not your GitHub password).

### 3. (Optional) Store it so you’re not asked every time

- **macOS Keychain** (default): The first time you enter the token, Git can store it; subsequent pushes use it.
- To force Git to ask again (e.g. to switch account), clear the stored credential:
  ```bash
  git credential-osxkeychain erase
  host=github.com
  protocol=https
  ```
  Press **Enter** twice. Next push will prompt for username + token.

---

## Option B: SSH key for the other account

Use this when you use `git@github.com:...` URLs and want a separate key for the other account.

### 1. Generate a new SSH key (don’t overwrite existing)

Use a **different filename** so it doesn’t replace your current key:

```bash
ssh-keygen -t ed25519 -C "your-other-account@email.com" -f ~/.ssh/id_ed25519_github_other
```

- When prompted for a passphrase, you can set one or leave it empty.
- This creates:
  - `~/.ssh/id_ed25519_github_other` (private key – keep secret)
  - `~/.ssh/id_ed25519_github_other.pub` (public key – add to GitHub)

### 2. Add the key to your SSH agent

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_github_other
```

### 3. Add the **public** key to the other GitHub account

1. Copy the public key to your clipboard:
   ```bash
   pbcopy < ~/.ssh/id_ed25519_github_other.pub
   ```
2. Log in to GitHub as the **other** account.
3. Go to **Settings** → **SSH and GPG keys** → **New SSH key**  
   Or: **https://github.com/settings/keys**
4. Paste the key, give it a title (e.g. `Mac – other account`), then **Add SSH key**.

### 4. Use this key only for GitHub when using the other account

Create or edit `~/.ssh/config`:

```
# Default GitHub (e.g. main account)
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519   # your existing key

# Other GitHub account – use with: git clone git@github-other:USER/repo.git
Host github-other
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_github_other
```

For repos that should use the **other** account, clone with the alias:

```bash
git clone git@github-other:OTHER_USERNAME/repo-name.git
```

Then in that repo, set the Git user so commits use the other account:

```bash
git config user.name "Other Account Name"
git config user.email "your-other-account@email.com"
```

---

## Summary

| Goal                         | Use |
|-----------------------------|-----|
| Push via HTTPS with other account | **Personal Access Token** (Option A) as password. |
| Push via SSH with other account   | **New SSH key** (Option B) + `Host github-other` in `~/.ssh/config`. |

For switching which GitHub account Cursor uses (Copilot, PRs, etc.), see [GITHUB_ACCOUNT_SWITCH.md](./GITHUB_ACCOUNT_SWITCH.md).
