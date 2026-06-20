import Foundation

/// Central configuration. Points at the ISOLATED local Supabase by default.
/// The production Supabase is never referenced here.
enum AppConfig {
    /// Local Supabase API URL (from `supabase start`). The iOS Simulator can reach 127.0.0.1.
    static let supabaseURL = URL(string: "http://127.0.0.1:54321")!

    /// Local anon key (shared dev default from `supabase status`). Safe — local only.
    static let supabaseAnonKey =
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0"

    /// Custom URL scheme used for OAuth redirect (registered in Info.plist in Phase 1 auth step).
    static let oauthRedirectURL = URL(string: "app.mytmclub.ios://auth-callback")!
}
