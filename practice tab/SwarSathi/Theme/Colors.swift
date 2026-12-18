//
//  Colors.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//


//all the colours and the corner radius lives here so if we want to change the theme of our app so its just the change in one file only
import SwiftUI


//255 beacuse any RGB code is represented using 8 bits and 2^8 = 256, if we start from 0 then we can go upto 255 hence to keep the range of R,G,B between 0.0-1.0 we devide the decimal equivalent from 255

//0xFF used for masking & and hexadecimal number with 0xFF it will mask all the digits except last two

extension Color {
    // Color(hex: 0x7A2730) -> maroon
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,//>>16 remove the last 4 digits from hexadecimal number
            green: Double((hex >> 8) & 0xFF) / 255,//>>8 removes the lase 2 digits from the hexadecimal number
            blue: Double(hex & 0xFF) / 255
        )
    }
}

// An enum with no cases is just a tidy namespace for constants.
enum AppColor {
    static let background = Color(hex: 0xFDF9F3)
    static let card       = Color(hex: 0xFFFDF8)
    static let cardStroke = Color(hex: 0xEDE3CE)
    static let maroon     = Color(hex: 0x7A2730)
    static let sand       = Color(hex: 0xEDDDB7)
    static let sandSoft   = Color(hex: 0xF7EDD6)
    static let gold       = Color(hex: 0xC9A357)
    static let ink        = Color(hex: 0x2A1B19)
    static let muted      = Color(hex: 0x725B51)
}

//CGFloat: A numeric type commonly used for dimensions in SwiftUI.
enum AppRadius {
    static let card: CGFloat = 16
    static let control: CGFloat = 12
}
