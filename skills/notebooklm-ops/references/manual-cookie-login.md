# Troubleshooting & Manual Cookie Login Guide

When Google invalidates session cookies (typically every 2–4 weeks), `nlm` commands fail with `Authentication expired` or `Cookies have expired`.

## Step 1: Check & Try Headless Refresh

```powershell
nlm login --check
```

If stale, try non-interactive headless refresh first:

```powershell
nlm auth refresh
nlm login --check
```

If headless refresh fails (or browser profile has signed out), run interactive login (`nlm login`) or fall back to manual cookie extraction below.

---

## Step 2: Manual Cookie Extraction Fallback

1. Log in to [https://notebooklm.google.com](https://notebooklm.google.com) in Chrome/Chromium.
2. Open **Developer Tools** (`F12` or `Ctrl+Shift+I`).
3. Select the **Network** tab and filter by `batchexecute`.
4. Click on any notebook in the UI to trigger a background request.
5. Click the `batchexecute` request on the left.
6. In **Headers -> Request Headers**, copy the full `cookie:` string into a temporary local file (e.g., `cookie.txt`).
7. Import the cookies via CLI:
   ```powershell
   nlm login --manual --file cookie.txt
   nlm login --check
   ```
8. Delete `cookie.txt` immediately after verification.
