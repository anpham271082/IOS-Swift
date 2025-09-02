//
//  Home.swift
//  MarvelAPI
//
//  Created by recherst on 2021/8/17.
//

import SwiftUI

struct Marvel: View {
    @StateObject var marvelData = MarvelViewModel()
    var body: some View {
        TabView {
            // Characters view
            CharactersView()
                .tabItem {
                    Image(systemName: "person.3.fill")
                    Text("Characters")
                }
                // Set environment object
                // So that we can access data on character view
                .environmentObject(marvelData)
            ComicsView()
                .tabItem {
                    Image(systemName: "books.vertical.fill")
                    Text("Comics")
                }
                .environmentObject(marvelData)
        }
    }
}
