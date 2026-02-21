//
//  Alert.swift
//  BarCodeScanner
//
//  Created by Harpreet Singh on 15/10/23.
//

import Foundation
import SwiftUI

struct AlertItem:Identifiable{
    let id = UUID()
    let title:String
    let message:String
    let dissmisButton: Alert.Button
}

struct AlertContext{
    static let invalidDeviceInput  = AlertItem(title: "Invalid Device Input",
                                               message: "Something is wrong with camera we are unable to capture the input.",
                                               dissmisButton: .default(Text("OK")))
    static let invalidScannedType  = AlertItem(title: "Invalid Scan Type",
                                               message: "The value scanned is not valid. This app scans EAN-8 and EAN-13.",
                                               dissmisButton: .default(Text("OK")))
}
