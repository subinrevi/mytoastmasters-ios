import AuthenticationServices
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

    /// Google Sign-In via Supabase OAuth. Presents an `ASWebAuthenticationSession`
    /// (handled inside the SDK), then redirects back through `oauthRedirectURL`.
    /// The resulting session also arrives via `authStateChanges` in `bootstrap()`.
    /// Requires the Google provider to be enabled in the Supabase project and the
    /// redirect URL allow-listed there.
    func signInWithGoogle() async {
        errorMessage = nil
        do {
            _ = try await auth.signInWithOAuth(
                provider: .google,
                redirectTo: AppConfig.oauthRedirectURL
            )
        } catch is CancellationError {
            // User dismissed the web sheet — not an error worth surfacing.
        } catch {
            // ASWebAuthenticationSession cancellation also comes through here.
            if (error as NSError).code == ASWebAuthenticationSessionError.canceledLogin.rawValue {
                return
            }
            errorMessage = error.localizedDescription
        }
    }

    func signOut() async {
        try? await auth.signOut()
        session = nil
    }
}
