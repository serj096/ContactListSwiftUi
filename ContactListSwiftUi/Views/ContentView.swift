//
//  ContentView.swift
//  ContactListSwiftUi
//
//  Created by serj on 02.09.2025.
//

import SwiftUI


struct ContentView: View {
    private let persons = DataStore().generatePersons()
    
    var body: some View {
        TabView {
            ContactListView(persons: persons)
                .tabItem {
                    Label("All Contacts", systemImage: "list.bullet")
                }
            
            ContactsTabView(persons: persons)
                .tabItem {
                    Label("Details", systemImage: "person.3.fill")
                }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
