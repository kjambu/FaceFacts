//
//  FaceFactsApp.swift
//  FaceFacts
//
//  Created by Jambu Krishnamurthy on 11/3/25.
//

import SwiftData
import SwiftUI

@main
struct FaceFactsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        //when the app runs for the first timethis creates the underlying data storage
        //      basically it creates a database behind the scenes ( i think sqllite)
        //on subsequent runs, it will load the data from storage to the app
        // this also creates a model context for us called the main context
        //    and it also places the model context in the SwiftUI environment
        // and the @Query macro in ContentView know to find the model context
        .modelContainer(for: Person.self)
    }
}
