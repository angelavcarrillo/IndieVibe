//
//  Toolbar.swift
//  indieVibe
//
//  Created by Angela on 4/22/25.
//

import SwiftUI

struct BottomToolbar: View {
    var currentPage: String

    var body: some View {
        HStack(spacing: 0) {
            NavigationLink(destination: HomePage()) {
                Text("Home")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .foregroundColor(.white)
                    .background(currentPage == "Home" ? Color.gray.opacity(1.0) : Color.clear)
            }

            NavigationLink(destination: FavoritesPage()) {
                Text("Favorites")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .foregroundColor(.white)
                    .background(currentPage == "Favorites" ? Color.gray.opacity(1.0) : Color.clear)
            }

            NavigationLink(destination: UserRegistration()) {
                Text("Profile")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .foregroundColor(.white)
                    .background(currentPage == "UserRegistration" ? Color.gray.opacity(1.0) : Color.clear)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 50)
        .background(Color.gray.opacity(0.8))
    }
}

#Preview {
    HomePage()
}

