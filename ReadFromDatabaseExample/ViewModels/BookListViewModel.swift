//
//  BookListViewModel.swift
//  ReadFromDatabaseExample
//
//  Created by Sadie Mabbott on 2026-05-07.
//

import OSLog
import Supabase
import Foundation
 
// MARK: View state enumeration
//
//       What is happening with data for the related view right now?
//
enum ViewState {
    case loading
    case loaded
    case error
}
 
// VIEW MODEL
@Observable
class BookListViewModel {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this class, or, be initialized with a default value
    
    // Most view models are going to have an array 👇
    
    // Initialize an empty array of books when the view model is first created
    var books: [Book] = []
 
    // What is happening with this view model's data right now?
    var state: ViewState = .loading
        
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties
 
    // MARK: Initializers
    // Initializers get an instance of a class ready to be used
    init() {
        
        // Gets books from database
        Task {
            try await getBooks()
        }
    }
    
    // MARK: Functions
    // Functions take action using information provided through parameters
    func getBooks() async throws {
        Logger.database.info("BookListViewModel: About to try loading list of books from database.")
        
        do {
            
            // Load information from the database into an array local to this do-catch block's scope
            let results: [Book] = try await supabase
                .from("book")
                .select()
                .execute()
                .value
            
            Logger.database.info("BookListViewModel: \(results.count) books retrieved; about to assign results to `books` array.")
            
            // Copy the contents of the locally-scoped array to the array that is a stored property of this view model
            self.books = results
            state = .loaded
            
        } catch {
            Logger.database.error("BookListViewModel: Could not load list of books.")
            Logger.database.error("\(String(describing: error))")
            state = .error
        }
    }
    
}
