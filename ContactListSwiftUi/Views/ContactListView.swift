//
//  ContactListView.swift
//  ContactListSwiftUi
//
//  Created by serj on 03.09.2025.
//

import SwiftUICore
import SwiftUI


struct ContactListView: View {
    let persons: [Person]
    
    var body: some View {
        NavigationStack {
            List(persons) { person in
                NavigationLink(destination: ContactDetailView(person: person)) {
                    Text(person.fullName)
                        .font(.headline)
                }
            }
            .navigationTitle("Contacts")
        }
    }
}
