//
//  ArtistPage.swift
//  indieVibe
//
//  Created by Angela on 4/3/25.
//
import SwiftUI

struct ArtistPage: View {
    @State private var wavePhase: CGFloat = 0
    @State private var timer: Timer? = nil

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView {
                    VStack(spacing: 1) {
                        Spacer(minLength: 10)

                        Image("appleDancer")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 410, height: 320)
                            .cornerRadius(20)
                            .shadow(radius: 10)
                            .overlay(
                                VStack {
                                    Text("Artist Name")
                                        .font(.system(size: 36, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 100)
                                        .padding(.vertical, 10)
                                        .background(
                                            Color.black.opacity(0.25)
                                                .blur(radius: 30)
                                        )
                                        .cornerRadius(10)
                                        .shadow(radius: 5)
                                        .padding(.top, 170)
                                }
                            )
                            .padding(.top,-60)

                        HStack(spacing: 0) {
                            Button("Comments") {
                                // link to new page
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.7))
                            .foregroundColor(.white)

                            Button("Links") {
                                // link to new page
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.7))
                            .foregroundColor(.white)

                            Button("Events") {
                                // link to new page
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.7))
                            .foregroundColor(.white)
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .frame(width: 400)
                        .padding(.top, -30)

                        Text("About the artist")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .padding()

                        Text("Short biography from the artist to tell users about themselves. Here you find their genre, inspirations and more.")
                            .multilineTextAlignment(.leading)
                            .padding(.horizontal, 10)

                        HStack {
                            Image("appleDancer")
                                .resizable()
                                .aspectRatio(1, contentMode: .fill)
                                .frame(width: 50, height: 50)
                                .clipped()
                                .cornerRadius(10)
                                .padding()

                            SoundWave(phase: wavePhase)
                                .frame(width: 200, height: 30)
                                .padding(.leading, -20)
                        }

                        Text("Discography")
                            .multilineTextAlignment(.leading)
                            .font(.headline)
                            .padding(EdgeInsets(top: 20, leading: -180, bottom: 0, trailing: 0))

                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHStack(spacing: 0) {
                                ForEach(0..<10) { index in
                                    VStack {
                                        Image("albumArt")
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 90, height: 90)
                                            .clipShape(RoundedRectangle(cornerRadius: 15))
                                            .shadow(radius: 5)
                                            .padding(EdgeInsets(top: 15, leading: 20, bottom: 0, trailing: 30))
                                    }
                                }
                            }
                        }
     
                        Image("socialMedia")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 300, height: 250)
                            .padding(EdgeInsets(top:-30, leading: 15, bottom: 0, trailing: 30))
                    }
                    .padding(.horizontal)
                }

                Spacer(minLength: 0)

                BottomToolbar(currentPage: "Artist")
                    .padding(.bottom,-35)
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .onAppear {
                timer = Timer.scheduledTimer(withTimeInterval: 0.02, repeats: true) { _ in
                    wavePhase += 0.02
                }
            }
            .onDisappear {
                timer?.invalidate()
                timer = nil
            }
        }
    }
}

struct SoundWave: View {
    var phase: CGFloat

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height
            let barCount = 30
            let barWidth = width / CGFloat(barCount)

            HStack(spacing: 2) {
                ForEach(0..<barCount, id: \.self) { i in
                    let x = CGFloat(i) / CGFloat(barCount)
                    let value = abs(sin((x + phase / 10) * 10 * .pi))
                    let barHeight = value * height

                    Rectangle()
                        .fill(Color.black)
                        .frame(width: barWidth - 2, height: barHeight)
                        .cornerRadius(1)
                }
            }
        }
    }
}

#Preview {
    ArtistPage()
}
