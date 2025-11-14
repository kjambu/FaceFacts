//
//  EditPersonView.swift
//  FaceFacts
//
//  Created by Jambu Krishnamurthy on 11/3/25.
//

import SwiftUI

struct EditPersonView: View {
    //@bindable basically allows us to use $person.name below
    @Bindable var person: Person
    
    var body: some View {
        Form {
            Section{
                TextField("Name", text: $person.name)
                    .textContentType(.name)
                TextField("Email Address", text: $person.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }
            Section("Notes"){
                TextField("Details about this person", text:
                            $person.details, axis: .vertical)
            }
        }
        .navigationTitle("Edit Person")
        .navigationBarTitleDisplayMode(.inline)
    }
}

//#Preview {
//    EditPersonView()
//}
