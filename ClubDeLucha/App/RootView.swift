//
//  RootView.swift
//  ClubDeLucha
//
//  Created by Jose on 28/10/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import SwiftUI

struct RootView: View {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some View {
        Group {
            switch coordinator.authenticationState {
            case .notAuthenticated:
                PhoneLoginView(viewModel: PhoneLoginViewModel(authService: DependencyContainer.shared.makeAuthService()))
                    .onAppear {
                        print("✅ RootView: Showing PhoneLoginView (not authenticated)")
                    }
            case .authenticated:
                MainTabView(viewModel: MainTabViewModel())
                    .onAppear {
                        print("✅ RootView: Showing MainTabView (authenticated)")
                    }
            }
        }
        .background(Color(.systemBackground))
        .environmentObject(coordinator)
        .onAppear {
            print("✅ RootView appeared")
            print("✅ Authentication state: \(coordinator.authenticationState)")
        }
    }
}

#Preview {
    RootView()
}
