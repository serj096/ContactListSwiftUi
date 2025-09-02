//
//  DataStore.swift
//  ContactListSwiftUi
//
//  Created by serj on 03.09.2025.
//


final class DataStore {
    private let firstNames = ["Alice", "Bob", "Charlie", "Diana", "Ethan", "Fiona"]
    private let lastNames = ["Smith", "Johnson", "Brown", "Williams", "Jones", "Miller"]
    private let emails = ["alice@mail.com", "bob@mail.com", "charlie@mail.com", "diana@mail.com", "ethan@mail.com", "fiona@mail.com"]
    private let phones = ["+1234567890", "+1987654321", "+1122334455", "+1098765432", "+1012345678", "+1223344556"]
    
    func generatePersons() -> [Person] {
        var tempFirstNames = firstNames.shuffled()
        var tempLastNames = lastNames.shuffled()
        var tempEmails = emails.shuffled()
        var tempPhones = phones.shuffled()
        
        let count = min(tempFirstNames.count, tempLastNames.count, tempEmails.count, tempPhones.count)
        var persons: [Person] = []
        
        for i in 0..<count {
            let person = Person(
                firstName: tempFirstNames[i],
                lastName: tempLastNames[i],
                email: tempEmails[i],
                phone: tempPhones[i]
            )
            persons.append(person)
        }
        return persons
    }
}