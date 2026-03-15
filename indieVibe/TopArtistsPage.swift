//
//  TopArtistsPage.swift
//
//
//  Created by Quen Williams on 4/1/25.
//

import SwiftUI

struct TopArtistBlueButton: ButtonStyle {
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

struct TopArtistsPage: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 45) {
                    Text("Top Artists")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top, 50)
                    
                    ForEach(0..<5) { _ in
                        ZStack(alignment: .leading) {
                            NavigationLink(destination: ArtistPage()) {
                                VStack {
                                    Text("Artist Name")
                                        .font(.headline)
                                        .padding(.horizontal,80)
                                        .frame(maxWidth: .infinity, minHeight: 10, alignment: .leading)
                                    Text("Genre")
                                        .font(.subheadline)
                                        .padding(.horizontal,90)
                                        .frame(maxWidth: .infinity, minHeight: 10, alignment: .leading)
                                }
                                    //.padding()
                                
                            }
                            .buttonStyle(TopArtistBlueButton())
                            
                            
                            Image("dancerBlueImg")
                                .resizable()
                                .frame(width: 55, height: 55)
                                .clipShape(Circle())
                                .shadow(radius: 10)
                                .padding(.leading, 20)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding()
                BottomToolbar(currentPage: "Artist")
                    .padding(.bottom, -35)
            }

        }
    }
}

#Preview {
    TopArtistsPage()
}
