//
//  FavoritesPage.swift
//  indieVibe
//
//  Created by Angela on 4/24/25.
//

import SwiftUI

struct FavoritesBlueButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue, Color.green]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .foregroundColor(.white)
            .clipShape(Capsule())
            .shadow(radius: 5)
    }
}

struct FavoritesPage: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 45) { //check vstack soacing!!
                    Text("Favorites")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top, 50)
                    
                    ForEach(0..<5) { _ in
                        ZStack(alignment: .leading) {
                            NavigationLink(destination: ArtistPage()) {
                                Text("Artist Name")
                                    .font(.headline)
                                    .padding(.horizontal,80)
                                    .frame(maxWidth: .infinity, minHeight: 50, alignment: .leading)
                            }
                            .buttonStyle(HipHopBlueButton())
                            
                            Image("dancerBlueImg")
                                .resizable()
                                .frame(width: 55, height: 55)
                                .clipShape(Circle())
                                .shadow(radius: 10)
                                .padding(.leading, 25)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding()
                BottomToolbar(currentPage: "Favorites")
                    .padding(.bottom, -35)
            }
         
        }
    }
}


#Preview {
    FavoritesPage()
}
