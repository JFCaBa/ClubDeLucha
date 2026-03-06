//
//  ProfileView.swift
//  ClubDeLucha
//
//  Created by Jose on 28/10/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = DependencyContainer.shared.makeProfileViewModel()
    @State private var showLogoutConfirmation = false
    @EnvironmentObject private var coordinator: AppCoordinator
    
    private let menuItems = [
        MenuItem(title: "Edit Profile".localised, icon: "person.circle", action: .editProfile),
        MenuItem(title: "Settings".localised, icon: "gearshape.fill", action: .settings)
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            } else if let profile = viewModel.profile {
                profileHeader(profile)
            }
            Spacer()
            menuList
        }
        .padding(.top, 20)
        .navigationTitle("Profile".localised)
    }
    
    private func profileHeader(_ profile: Profile) -> some View {
        HStack(spacing: 16) {
            Image(systemName: "person.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .clipped()
            
            VStack(alignment: .leading, spacing: 4) {
                Text(profile.name)
                    .font(.title2)
                    .bold()
                Text(profile.location)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
    }
    
    private func menuRow(_ item: MenuItem) -> some View {
        NavigationLink(value: item.action) {
            VStack(spacing: 0) {
                Spacer()
                HStack {
                    Image(systemName: item.icon)
                        .frame(width: 24)
                    Text(item.title)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                Spacer()
            }
            .padding()
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(12)
            .foregroundColor(.secondary)
        }
    }
    
    private var menuList: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(menuItems) { item in
                    menuRow(item)
                }
                
                Spacer()
                
                HStack(spacing: 0) {
                    Spacer()
                    
                    Button("Log Out".localised) {
                        showLogoutConfirmation = true
                    }
                    .foregroundColor(.red)
                    .confirmationDialog("confirm_logout".localised, isPresented: $showLogoutConfirmation) {
                        Button("Log Out".localised, role: .destructive) {
                            coordinator.authenticationState = .notAuthenticated
                        }
                        Button("Cancel".localised, role: .cancel) {}
                    }
                    
                    Spacer()
                }
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(12)
            }
            .padding()
        }
    }
}

#Preview {
    ProfileView()
        .withTestDependencies()
}
