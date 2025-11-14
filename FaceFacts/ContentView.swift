//
//  ContentView.swift
//  FaceFacts
//
//  Created by Jambu Krishnamurthy on 11/3/25.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    //to get the path where the data is stored
    @Environment(\.modelContext) var modelContext
    
    //@State works both ways when used with $path below
    @State private var path = [Person]()
    
    //this will automatically load and keep
    //      refreshing from underlyingthe db storage
    @Query var people: [Person]
    
    var body: some View {
        NavigationStack(path: $path){
            List{
                ForEach(people) {person in
                    NavigationLink(value: person) {
                        Text(person.name)
                    }
                }
            }
            .navigationTitle("FaceFacts")
            .navigationDestination(for:
                Person.self) { person in
                EditPersonView(person: person)
            }
                .toolbar {
                    Button("Add Person", systemImage: "plus",
                           action: addPerson)
                    
                }
        }
    }
    func addPerson(){
        let person = Person(name: "", emailAddress: "", details: "")
        //this person is @Bindable var person: Person
        //in EditPersonView
        modelContext.insert(person)
        path.append(person)
    }
}

#Preview {
    ContentView()
}
    
