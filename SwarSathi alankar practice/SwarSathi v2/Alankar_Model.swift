//
//  Alankar_Model.swift
//  SwarSathi v2
//
//  Created by Super Charge 2 on 08/12/26.
//


import SwiftUI

struct Alankar: Identifiable {
    let id = UUID()
    let number: Int
    let name: String
    let swaras: [String]
}

struct Swara: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let symbol: String
}

let availableSwaras = [
    Swara(name: "Sa", type: "Shuddh", symbol: "Sa"),

    Swara(name: "Re", type: "Komal", symbol: "Re♭"),
    Swara(name: "Re", type: "Shuddh", symbol: "Re"),

    Swara(name: "Ga", type: "Komal", symbol: "Ga♭"),
    Swara(name: "Ga", type: "Shuddh", symbol: "Ga"),

    Swara(name: "Ma", type: "Shuddh", symbol: "Ma"),
    Swara(name: "Ma", type: "Tivra", symbol: "Ma♯"),

    Swara(name: "Pa", type: "Shuddh", symbol: "Pa"),

    Swara(name: "Dha", type: "Komal", symbol: "Dha♭"),
    Swara(name: "Dha", type: "Shuddh", symbol: "Dha"),

    Swara(name: "Ni", type: "Komal", symbol: "Ni♭"),
    Swara(name: "Ni", type: "Shuddh", symbol: "Ni")
]
//Sample data

let presetAlankars = [
    Alankar(number: 1, name: "Alankar 1",
            swaras: ["Sa", "Re", "Ga", "Pa", "Ga", "Re", "Sa"]),

    Alankar(number: 2, name: "Alankar 2",
            swaras: ["Sa", "Ga", "Ma", "Ga", "Re", "Sa"]),

    Alankar(number: 3, name: "Alankar 3",
            swaras: ["Sa", "Sa", "Re", "Re", "Ga", "Ga", "Pa", "Pa"]),

    Alankar(number: 4, name: "Alankar 4",
            swaras: ["Sa", "Re", "Re", "Ga", "Ma", "Ma"]),

    Alankar(number: 5, name: "Alankar 5",
            swaras: ["Sa", "Re", "Ga", "Ma", "Pa", "Ma", "Ga", "Re", "Sa"])
]

let sampleCustomAlankars = [
    Alankar(number: 1, name: "My Alankar 1",
            swaras: ["Sa", "Re", "Ga", "Re", "Ma", "Pa", "Ga", "Re", "Sa"]),

    Alankar(number: 2, name: "My Alankar 2",
            swaras: ["Sa", "Ga", "Ma", "Ga", "Re", "Sa", "Re", "Sa"]),

    Alankar(number: 3, name: "My Alankar 3",
            swaras: ["Sa", "Ga", "Ma", "Ga", "Re", "Pa"]),

    Alankar(number: 4, name: "My Alankar 4",
            swaras: ["Sa", "Ga", "Ma", "Re", "Sa", "Ma"]),

    Alankar(number: 5, name: "My Alankar 5",
            swaras: ["Sa", "Re", "Ga", "Pa", "Ga", "Re", "Sa"])
]



let cream = Color(red: 254/255.0,
                  green: 251/255.0,
                  blue: 244/255.0)

let burgundy = Color(red: 113/255.0,
                     green: 40/255.0,
                     blue: 47/255.0)

let golden = Color(red: 238/255.0,
                   green: 223/255.0,
                   blue: 188/255.0)

let brown = Color(red: 99/255.0,
                  green: 84/255.0,
                  blue: 68/255.0)

let borderColor = Color(red: 231/255.0,
                        green: 221/255.0,
                        blue: 202/255.0)
