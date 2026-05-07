//
//  Book.swift
//  ReadFromDatabaseExample
//
//  Created by Sadie Mabbott on 2026-05-07.
//

import Foundation

// MODEL
//
// NOTE: Model names should be singular       
struct Book: Identifiable, Codable {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this structure, or, be initialized with a default value
    
    // Unique identifier to conform to Identifiable protocol
    // This is initialized with a default value
    let id: Int //Database rows are identified by a unique integer
    let title: String
    let datePublished: Date
    let genreId: Int
    
    //MARK: Enumeration(s)
    

    //Provide encoding and decoding hints to map column names to stored property names
    
    enum CodingKeys: String, CodingKey {
        case id     //No mapping necassary; datebase column name matches
        case title  //No mapping necassary
        case datePublished = "date_published"
        case genreId = "genre_id"
    }
    
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties
    
    
    
    // MARK: Functions
    // Functions take action using information provided through parameters
    
    

}

// Create several instances of your structure...


// Now create an array containing the instances above
