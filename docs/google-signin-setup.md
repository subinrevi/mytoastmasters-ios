# Google Sign-In — setup & resume notes

Status as of 2026-06-20. Pick this up next session.

## TL;DR
The iOS code for Google sign-in is **done and building**. What's left is **account
setup you must do** (a personal Supabase project + Google OAuth credentials), then
plugging the project URL/anon key into `AppConfig.swift` and testing the flow.

The login screen's red text ("Google sign-in isn't configured yet…") is **gone in
code** — it was a deliberate stub, now replaced with the real OAuth flow. It will only
work once the steps below are complete.

---

## ✅ Already done (in the repo)
- `Sources/Features/Auth/AuthViewModel.swift` — `signInWithGoogle()` now runs the real
  Supabase OAuth flow (`auth.signInWithOAuth(provider: .google, redirectTo:)`), which
  presents an in-app web sheet and completes the session. User-cancellation is handled
  silently.
- `project.yml` — registers the custom URL scheme `app.mytmclub.ios` via an explicit
  `info` block so the OAuth redirect (`app.mytmclub.ios://auth-callback`) returns into
  the app. (The generated `Sources/Info.plist` is gitignored.)
- Builds clean: `xcodegen generate && xcodebuild -scheme MyTMClub …` → BUILD SUCCEEDED.

## ⛔ Not done yet (the only blockers)
- No personal Supabase project created → app still points at the web app's local
  instance (`http://127.0.0.1:54321`) in `Sources/Core/AppConfig.swift`.
- Google OAuth provider not configured.

> **Isolation rule:** use a NEW project under your personal Supabase account. Never
> touch the web app's production project (`kbrhcwaodnofxocvnayy`).

---

## 📋 Steps to do next session

### 1. Create the isolated Supabase project (personal account)
- supabase.com → **New project** (suggested name: `mytmclub-ios-dev`).
- **Project Settings → API** → copy the **Project URL** and the **anon / public key**.

### 2. Create a Google OAuth client
- Google Cloud Console → **APIs & Services → Credentials**.
- **Create credentials → OAuth client ID → Application type: Web application**.
- **Authorized redirect URIs** → add:
  `https://<YOUR-PROJECT-REF>.supabase.co/auth/v1/callback`
  (the `<YOUR-PROJECT-REF>` is the subdomain in your Project URL.)
- Copy the **Client ID** and **Client secret**.
- (You may also need to configure the OAuth consent screen if prompted — External,
  add yourself as a test user.)

### 3. Enable Google in Supabase
- Dashboard → **Authentication → Providers → Google** → toggle on.
- Paste the **Client ID** + **Client secret** from step 2 → Save.

### 4. Allow the app's redirect URL
- Dashboard → **Authentication → URL Configuration → Redirect URLs**.
- Add: `app.mytmclub.ios://auth-callback`

### 5. Point the app at the new project
- Edit `Sources/Core/AppConfig.swift`:
  - `supabaseURL` → your Project URL
  - `supabaseAnonKey` → your anon key (safe to commit; it's public by design)
- Rebuild and run.

### 6. Test the flow
- Tap **Continue with Google** → Google consent sheet appears → after consent it
  redirects back via `app.mytmclub.ios://auth-callback` → app shows an authenticated
  session (Dashboard).
- You do the actual Google consent tap (needs a real Google account).

---

## Notes / gotchas
- A brand-new Supabase project has **no app tables** yet — fine for testing sign-in,
  since Google auth only needs Supabase's built-in `auth.users`. Seed the app schema
  later when the Dashboard needs data.
- Current auth method is **web-based OAuth via Supabase** (no extra dependencies). If
  you later want the **native** Google account-picker UX, switch to the GoogleSignIn
  Swift package + `signInWithIdToken` (needs an extra iOS OAuth client ID).
- Build workflow reminder: this is an **XcodeGen** project. After changing `project.yml`
  or adding files under `Sources/`, run `xcodegen generate` — don't hand-edit the
  `.xcodeproj` (it's gitignored and regenerated).
