//
//  Person.swift
//  ContactListSwiftUi
//
//  Created by serj on 03.09.2025.
//

import Foundation


struct Person: Identifiable {
    let id = UUID()
    let firstName: String
    let lastName: String
    let email: String
    let phone: String
    
    var fullName: String { "\(firstName) \(lastName)" }
}
