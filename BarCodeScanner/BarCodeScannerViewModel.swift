//
//  BarCodeScannerViewModel.swift
//  BarCodeScanner
//
//  Created by Harpreet Singh on 15/10/23.
//

import Foundation
import SwiftUI

final class BarCodeScannerViewModel: ObservableObject {
    @Published var scannedCode = ""
    @Published var alertItem:AlertItem?
    
    var statusText:String{
        scannedCode.isEmpty ? "Not Yet Scanned" : scannedCode
    }
    var statusColor:Color{
        scannedCode.isEmpty ? .red : .green
    }
}
