//
//  GenresPage.swift
//  indieVibe
//
//  Created by Angela on 4/3/25.
//
import SwiftUI

struct GradientButton: View {
    var title: String
    var gradientColors: [Color]

    var body: some View {
        NavigationLink(destination: GenresArtistPage()) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(LinearGradient(
                    gradient: Gradient(colors: gradientColors),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing))
                .cornerRadius(10)
                .shadow(radius: 5)
        }
    }
}

struct GenresPage: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Genres")
                    .fontWeight(.bold)
                    .font(.largeTitle)

                Grid(horizontalSpacing: 24, verticalSpacing: 24) {
                    GridRow {
                        GradientButton(title: "Pop", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Rock", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "R&B", gradientColors: [Color.blue, Color.green])
                    }

                    GridRow {
                        GradientButton(title: "Hip-Hop", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Country", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Jazz", gradientColors: [Color.blue, Color.green])
                    }

                    GridRow {
                        GradientButton(title: "Soul", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Folk", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Blues", gradientColors: [Color.blue, Color.green])
                    }

                    GridRow {
                        GradientButton(title: "Grunge", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Metal", gradientColors: [Color.blue, Color.green])
                        GradientButton(title: "Classical", gradientColors: [Color.blue, Color.green])
                    }
                }
                .padding()

                BottomToolbar(currentPage: "Genres")
                    .padding(.bottom, -35)
            }
        }
    }
}

#Preview {
    GenresPage()
}
        #Preview {
            GenresPage()
        }
