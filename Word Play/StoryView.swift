//
//  StoryView.swift
//  Word Play
//
//  Created by Alissa Dinsmore on 10/6/25.
//

import SwiftUI

struct StoryView: View {
    let words : Words
    var body: some View {
        Text(writeStory())
    }
    
    func writeStory() -> String {
        return (words.name0) + " and " + (words.name1) + " come out tonight! It's " + (words.holiday) + " and they are ready to " + (words.verb0) + ". So watch your " + (words.noun0) + " when " + (words.verb1) + " or treating, they want your " + (words.fruit0) + "! " + (words.name0) + " like pumpkins and " + (words.name1) + " like " + (words.vegetable0) + ". While " + (words.ingVerb0) + " on doors for all your " + (words.pluralNoun0) + ", watch the house down the " + (words.location) + ". It's scary with " + (words.animal) + " webs and broken " + (words.noun1) + ". " + (words.exclamation) + ", it's where the " + (words.noun2) + " and " + (words.noun3) + " live! " + (words.verb2) + " home and hide those " + (words.vegetable1) + "! "
    }
}

#Preview {
    StoryView(words: Words())
}
