import Foundation
import Supabase

/// Single shared Supabase client for the app. Session is persisted by the SDK
/// (Keychain-backed) with automatic token refresh.
final class SupabaseManager {
    static let shared = SupabaseManager()

    let client: SupabaseClient

    private init() {
        client = SupabaseClient(
            supabaseURL: AppConfig.supabaseURL,
            supabaseKey: AppConfig.supabaseAnonKey
        )
    }

    var auth: AuthClient { client.auth }
}
