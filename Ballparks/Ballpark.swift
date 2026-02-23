//
//  Ballpark.swift
//  Ballparks
//
//  Created by user289249 on 2/22/26.
//

import Foundation

struct Ballpark {
    let name: String
    let team: String
    let city: String
    let state: String
    let opened: Int
    let capacity: Int

    // Computed property (Module 7 concept)
    var location: String { "\(city), \(state)" }

    // Computed property for formatted capacity
    var capacityText: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: capacity)) ?? "\(capacity)"
    }
}
