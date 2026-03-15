//
//  ContentView.swift
//  Class Lab
//
//  Created by Quen Williams on 4/1/25.

import SwiftUI

struct UserRegistration: View {
    @State private var textInput = ""
       @State private var textInput2 = ""
       @State private var textInput3 = ""
       @State private var textInput4 = ""
       @FocusState private var focus: FormFieldFocus?
    
    var body: some View {
        NavigationStack {
                   VStack {
                       ZStack {
                           LinearGradient(gradient: Gradient(colors: [Color.blue, Color.green]), startPoint: .topLeading, endPoint: .bottomTrailing)
                               .frame(height: 1000)
                               .edgesIgnoringSafeArea(.all)
                           
                           VStack {
                               Text("Create an Account")
                                   .font(.largeTitle)
                                   .fontWeight(.bold)
                                   .padding(54)
                               
                               TextField("Username", text: $textInput)
                                   .textFieldStyle(.roundedBorder)
                                   .padding()
                               // onSubmit shows user response in control
                                   .onSubmit{
                                       print(textInput)
                                       focus = .password
                                   }
                               //focused generates the set cursor feature
                                   .focused($focus, equals: .username)
                               
                               
                               // 2nd text field
                               TextField("Password", text: $textInput2)
                                   .textFieldStyle(.roundedBorder)
                                   .padding()
                                   .focused($focus, equals: .password)
                               
                               
                               // 3rd text field
                               TextField("Confirm Password", text: $textInput3)
                                   .textFieldStyle(.roundedBorder)
                                   .padding()
                                   .focused($focus, equals: .confirmPass)
                               
                               // 4th text field
                               TextField("Email", text: $textInput4)
                                   .textFieldStyle(.roundedBorder)
                                   .padding()
                                   .focused($focus, equals: .email)
                               
                               NavigationLink(destination: HomePage() ) {
                                   Text("Skip")
                                       .font(.subheadline)
                                       .fontWeight(.light)
                                       .padding(54)
                                       .foregroundColor(.black)
            
                               }
                           }
                           .onAppear{
                               focus = .username
                           }
                       }
                   }
               }
           }
           enum FormFieldFocus: Hashable {
               case username, password, confirmPass, email
           }
       }
#Preview {
    UserRegistration()
}
