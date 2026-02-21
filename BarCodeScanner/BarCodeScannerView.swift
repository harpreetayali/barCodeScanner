//
//  ContentView.swift
//  BarCodeScanner
//
//  Created by Harpreet Singh on 14/10/23.
//

import SwiftUI

struct BarCodeScannerView: View {
    @StateObject var viewModel = BarCodeScannerViewModel()
    var body: some View {
        NavigationStack{
            VStack{
                ScannerView(scannedCode: $viewModel.scannedCode,alertItem: $viewModel.alertItem)
                    .frame(maxWidth: .infinity,maxHeight:300)
                Spacer()
                    .frame(height: 60)
                
                Label("Scanned Barcode:", systemImage: "barcode.viewfinder")
                    .font(.title)
                
                Text(viewModel.statusText)
                    .bold()
                    .font(.largeTitle)
                    .foregroundColor(viewModel.statusColor)
                    .padding()
                
            }.navigationTitle("Barcode Scanner")
                .alert(item: $viewModel.alertItem) { alertItem in
                    Alert(title: Text(alertItem.title), message: Text(alertItem.message), dismissButton: alertItem.dissmisButton)
                }
        }
    }
}

#Preview {
    BarCodeScannerView()
}
