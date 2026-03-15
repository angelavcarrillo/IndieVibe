//
//  ContentView.swift
//  indieVibe
//
//  Created by Angela on 4/1/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        NavigationStack {
                VStack {
                    NavigationLink(destination: HomePage()) {
                        
                        Image("indieVibeLogo")
                        
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .padding(.trailing)
                            //.ignoresSafeArea()
                            .frame(width: 400.0, height: 880.0)
                            //.border(Color.black, width: 10) //to check our frame we made whole image nav link
                            .padding(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 24))
                    }//end nav link to HomePage()
                    
                }
                .overlay(alignment: .topLeading){
                    NavigationLink(destination:UserRegistration()) {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 50)
                            .padding(EdgeInsets(top: 70, leading: 20, bottom: 40, trailing: 0))
                    }
                    
                }
                .overlay(alignment: .bottom) {
                    Text("AAQ")
                        .font(.system(size: 20, weight: .medium, design: .default))
                        .padding(EdgeInsets(top: 0, leading: 0, bottom: 140, trailing: 0))
                        //.foregroundColor(.white)
                }
                
            }
            }
        }
        


#Preview {
    ContentView()
}
