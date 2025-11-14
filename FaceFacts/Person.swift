//
//  Person.swift
//  FaceFacts
//
//  Created by Jambu Krishnamurthy on 11/3/25.
//

import Foundation
import SwiftData    //this will help save the below model data

//this will store a single person's data
@Model  //this tells SwiftData will handle this class,
        //you can right click and see what this macro actuall does
class Person {
    
    var name: String
    var emailAddress: String
    var details: String
    
    //this code comes automatically when you just type 'in'
    init(name: String, emailAddress: String, details: String) {
        self.name = name
        self.emailAddress = emailAddress
        self.details = details
    }
}
