import SwiftUI

/// Top-level auth gate: shows the login screen or the main app based on session.
struct RootView: View {
    @StateObject private var authVM = AuthViewModel()

    var body: some View {
        Group {
            if authVM.isLoading {
                ProgressView("Loading…")
            } else if authVM.session != nil {
                MainTabView()
                    .environmentObject(authVM)
            } else {
                LoginView()
                    .environmentObject(authVM)
            }
        }
        .task { await authVM.bootstrap() }
    }
}
