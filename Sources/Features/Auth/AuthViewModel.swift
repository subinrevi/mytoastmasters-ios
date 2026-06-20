import Foundation
import Supabase

/// Owns auth/session state for the whole app. Mirrors the web `AuthProvider`
/// (src/lib/auth.tsx): restore session on launch, then observe auth changes.
@MainActor
final class AuthViewModel: ObservableObject {
    @Published var session: Session?
    @Published var isLoading = true
    @Published var errorMessage: String?

    private let auth = SupabaseManager.shared.auth

    /// Restore any persisted session, then keep `session` in sync with auth events.
    func bootstrap() async {
        session = try? await auth.session
        isLoading = false
        for await change in auth.authStateChanges {
            session = change.session
        }
    }

    /// Google Sign-In. Real OAuth flow is wired once a Google client is configured
    /// in the local `supabase/config.toml` ([auth.external.google]); see Phase 1 notes.
    func signInWithGoogle() async {
        errorMessage =
            "Google sign-in isn't configured yet — add a Google OAuth client to the local Supabase config to enable it."
    }

    func signOut() async {
        try? await auth.signOut()
        session = nil
    }
}
