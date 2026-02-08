# Switch GitHub account in Cursor

To use a **different GitHub account** in Cursor (for pushing, PRs, Copilot, etc.):

## 1. Sign out of GitHub in Cursor

1. Click the **Account** icon (person icon) in the **bottom-left** of Cursor, or open **Cursor Settings** (Cmd + , on Mac, Ctrl + , on Windows).
2. Go to **Accounts** or **Features** and find **GitHub**.
3. Click **Sign out** next to the connected GitHub account.

## 2. Sign in with the other account

1. In the same **Accounts** area, click **Sign in to GitHub** (or **Connect to GitHub**).
2. Complete the sign-in in the browser using the **other** GitHub account.
3. Approve Cursor when GitHub asks for permissions.

Cursor will now use this account for GitHub features (push, pull, PRs, etc.) in this environment.

## 3. (Optional) Use the other account only for this repo (Git)

If you want **commits** in this project to use the other account’s name/email:

```bash
cd "/Users/rizwansabeer/Desktop/Cursor Projects/seo-web-design-agency"
git config user.name "Your Other Account Name"
git config user.email "your-other-account@email.com"
```

To set it **globally** for all repos on this machine:

```bash
git config --global user.name "Your Other Account Name"
git config --global user.email "your-other-account@email.com"
```

## 4. (Optional) Clear stored GitHub credentials

If **git push** still uses the old account (e.g. from macOS Keychain):

- **macOS**: Open **Keychain Access**, search for **github.com**, delete the GitHub entry so the next push will ask for login.
- **Or** in Terminal:
  ```bash
  git credential-osxkeychain erase
  host=github.com
  protocol=https
  ```
  Press **Enter** twice. Next `git push` will prompt for the account (use the other account’s username and a **Personal Access Token** as the password).

After this, the “GitHub account on Cursor” for this machine/session is the one you signed into in step 2; Git can be tuned with steps 3 and 4 if needed.
