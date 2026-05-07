//
//  Supabase.swift
//  ReadFromDatabaseExample
//
//  Created by Sadie Mabbott on 2026-05-07.
//

import Foundation
import Supabase
 
let supabaseURL = URL(string: "https://gypwwogqkmdwfnjwcqkr.supabase.co")!
 
let supabase = SupabaseClient(
    
    supabaseURL: supabaseURL,
    
    supabaseKey: "sb_publishable_xxuamcje9LAmsJ9OVILVAQ_KqP-pqQt",
    
    options: SupabaseClientOptions(
        auth: .init(
            // Opt-in to the new behavior for session handling
            emitLocalSessionAsInitialSession: true
        )
    )
    
)
