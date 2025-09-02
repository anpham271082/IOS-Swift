//
//  CharactersView.swift
//  MarvelAPI
//
//  Created by recherst on 2021/8/17.
//

import SwiftUI

struct CharactersView: View {
    @EnvironmentObject var marvelData: MarvelViewModel

    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false, content: {
                VStack(spacing: 15) {
                    // Search bar
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search Character", text: $marvelData.searchQuery)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal)
                    .background(Color.white)
                    // Shadow
                    .shadow(color: Color.black.opacity(0.06), radius: 5, x: 5, y: 5)
                    .shadow(color: Color.black.opacity(0.06), radius: 5, x: -5, y: -5)
                }
                .padding()

                if let characters = marvelData.fetchedCharacters {
                    if characters.isEmpty {
                        Text("No Results Found")
                            .padding(.top, 20)
                    } else {
                        // Displaying results
                        ForEach(characters) { character in
                            CharacterRowView(character: character)
                        }
                    }
                } else {
                    if marvelData.searchQuery != "" {
                        // Loading screen
                        ProgressView()
                            .padding(.top, 20)
                    }
                }
            })
            .navigationTitle("Marvel")
        }
    }
}
