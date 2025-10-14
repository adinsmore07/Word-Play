//
//  ContentView.swift
//  Word Play
//
//  Created by Alissa Dinsmore on 10/6/25.
//

import SwiftUI

struct ContentView: View {
    @State private var words = Words()
    var body: some View {
        NavigationView {
            VStack {
                Text("Please enter the requested words below")
                HStack {
                    CustomTextField(placeholder: "noun", variable: $words.noun0)
                    CustomTextField(placeholder: "noun", variable: $words.noun1)
                    CustomTextField(placeholder: "noun", variable: $words.noun2)
                    CustomTextField(placeholder: "noun", variable: $words.noun3)
                }
                HStack {
                    CustomTextField(placeholder: "plural noun", variable: $words.pluralNoun0)
                    CustomTextField(placeholder: "name", variable: $words.name0)
                    CustomTextField(placeholder: "name", variable: $words.name1)
                }
                HStack {
                    CustomTextField(placeholder: "holiday", variable: $words.holiday)
                    CustomTextField(placeholder: "location", variable: $words.location)
                    CustomTextField(placeholder: "animal", variable: $words.animal)
                }
                HStack {
                    CustomTextField(placeholder: "exclamation", variable: $words.exclamation)
                    CustomTextField(placeholder: "fruit", variable: $words.fruit0)
                    CustomTextField(placeholder: "vegetable", variable: $words.vegetable0)
                    CustomTextField(placeholder: "vegetable", variable: $words.vegetable1)
                }
                HStack {
                    CustomTextField(placeholder: "verb", variable: $words.verb0)
                    CustomTextField(placeholder: "verb", variable: $words.verb1)
                    CustomTextField(placeholder: "verb", variable: $words.verb2)
                    CustomTextField(placeholder: "ing verb", variable: $words.ingVerb0)
                }
                NavigationLink("Next", destination: StoryView(words : words))
                Spacer()
            }
            .navigationTitle("Word Play")
        }
    }
}

#Preview {
    ContentView()
}

struct Words {
    var name0 = ""
    var name1 = ""
    var holiday = ""
    var location = ""
    var animal = ""
    var exclamation = ""
    
    var noun0 = ""
    var noun1 = ""
    var noun2 = ""
    var noun3 = ""
    var pluralNoun0 = ""
    
    var fruit0 = ""
    var vegetable0 = ""
    var vegetable1 = ""
    var verb0 = ""
    var verb1 = ""
    var verb2 = ""
    var ingVerb0 = ""
}

struct CustomTextField: View {
    let placeholder : String
    let variable : Binding<String>
    var body : some View {
        TextField(placeholder, text: variable)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .autocapitalization(.none)
    }
}
