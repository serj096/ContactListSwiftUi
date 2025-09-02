//
//  ContactsTabView.swift
//  ContactListSwiftUi
//
//  Created by serj on 03.09.2025.
//

import SwiftUICore
import SwiftUI


struct ContactsTabView: View {
    let persons: [Person]
    
    var body: some View {
        TabView {
            List {
                ForEach(persons) { person in
                    Section(header: Text(person.fullName)) {
                        HStack {
                            Text("Email:")
                            Spacer()
                            Text(person.email)
                                .foregroundColor(.black)
                        }
                        HStack {
                            Text("Phone:")
                            Spacer()
                            Text(person.phone)
                                .foregroundColor(.black)
                        }
                    }
                }
            }
            
        }
    }
}
