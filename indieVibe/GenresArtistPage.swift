//
//  GenresArtistPage.swift
//  indieVibe
//  Created by Anwar Stanton on 4/22/25.
//
import SwiftUI

struct HipHopBlueButton: ButtonStyle {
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

struct GenresArtistPage: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 45) {
                    Text("Hip-Hop Artists")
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
                                    Text("Short bio...")
                                        .font(.subheadline)
                                        .padding(.horizontal,90)
                                        .frame(maxWidth: .infinity, minHeight: 10, alignment: .leading)
                                }
                                    //.padding()
                                
                            }
                            .buttonStyle(HipHopBlueButton())
                            
                            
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

    GenresArtistPage()
}

