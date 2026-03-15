//
//  HomePage.swift
//  indieVibe
//
//  Created by Angela on 4/1/25.
//

import SwiftUI

struct HomePage: View {
    let store = Store()
    
    var body: some View {
        
        NavigationStack {
            VStack {
                Text("Indie Vibe")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding()
                    
                NavigationLink("Top Artists", destination: TopArtistsPage() )
                    .multilineTextAlignment(.leading)
                    .font(.headline)
                    .foregroundColor(.black)
                    .padding(EdgeInsets(top:0, leading:-180, bottom: 0, trailing: 0))
                
                
                ScrollView(.horizontal, showsIndicators: false) {

                    LazyHStack(spacing: 0) {
                        ForEach(store.topArtistsImages) { sampleImage in
                            NavigationLink(destination: ArtistPage() ) {
    
                                VStack {
                                    Image("dancerBlueImg")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 90, height: 90)
                                        .clipShape(RoundedRectangle(cornerRadius: 15))
                                    //.cornerRadius(50)
                                        .shadow(radius: 5)
                                        .padding(EdgeInsets (top: -70, leading: 20, bottom: 0, trailing: 30))
                                    
                                }
                            }
                            
                        }
                    }
                }
            
            
                NavigationLink("Genres", destination: GenresPage() )
                        .multilineTextAlignment(.leading)
                        .font(.headline)
                        .foregroundColor(.black)
                        .padding(EdgeInsets(top:0, leading: -180, bottom: 0, trailing: 0))
                
                
                ScrollView(.horizontal, showsIndicators: false) {
                    
                    LazyHStack(spacing: 0) {
                        ForEach(store.topArtistsImages) { sampleImage in
                            NavigationLink(destination: GenresPage() ) {
                                VStack {
                                    Image("dancerYellowImg")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 90, height: 90)
                                        .clipShape(RoundedRectangle(cornerRadius: 15))
                                    //.cornerRadius(50)
                                        .shadow(radius: 5)
                                        .padding(EdgeInsets (top: -70, leading: 20, bottom: 0, trailing: 30))
                                    
                                }
                            }
                            
                        }
                    }
                }
                Text("New Artists")
                    .multilineTextAlignment(.leading)
                    .font(.headline)
                    .padding(EdgeInsets(top:0, leading: -180, bottom: 0, trailing: 0))
                
                ScrollView(.horizontal, showsIndicators: false) {
                    
                    LazyHStack(spacing: 0) {
                        ForEach(store.topArtistsImages) { sampleImage in
                            NavigationLink(destination: ArtistPage() ) {
                                VStack {
                                    Image("dancerGreenImg")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 90, height: 90)
                                        .clipShape(RoundedRectangle(cornerRadius: 15))
                                    //.cornerRadius(50)
                                        .shadow(radius: 5)
                                        .padding(EdgeInsets (top: -70, leading: 20, bottom: 0, trailing: 30))
                                    
                                    
                                }
                            }
                            
                        }
                    }
                }
                BottomToolbar(currentPage: "Home")
                    .frame(width: 400)
                    .padding(.bottom,-35)
                
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
        }
        
    }
}

#Preview {
    HomePage()
}
