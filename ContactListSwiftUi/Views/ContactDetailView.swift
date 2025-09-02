//
//  ContactDetailView.swift
//  ContactListSwiftUi
//
//  Created by serj on 03.09.2025.
//

import SwiftUICore


struct ContactDetailView: View {
    let person: Person
    
    var body: some View {
        VStack(spacing: 20) {
            
            Image(systemName: "person.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .foregroundColor(.black)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.black)
                    Text(person.phone)
                }
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.black)
                    Text(person.email)
                }
            }
            .font(.headline)
            
            Spacer()
        }
        .padding()
        .navigationTitle(person.fullName)
    }
}
