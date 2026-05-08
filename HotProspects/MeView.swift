//
//  MeView.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import CoreImage.CIFilterBuiltins
import SwiftUI

struct MeView: View {
    @AppStorage("name") private var name = ""
    @AppStorage("emailAddress") private var emailAddress = ""
    
    @State private var qrCodeUIImage = UIImage()
    
    let ciContext = CIContext()
    let qrCodeFilter = CIFilter.qrCodeGenerator()
    
    var body: some View {
        NavigationStack {
            Form {
                Section("My Details") {
                    TextField("Name", text: $name)
                        .textContentType(.name)  // Specifies the type of data requested, enabling iOS to offer autocomplete and improve UX.
                        .textInputAutocapitalization(.words)
                    
                    TextField("Email Address", text: $emailAddress)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                }
                Section("My QR Code") {
                    if name.isEmpty || emailAddress.isEmpty {
                        ContentUnavailableView(
                            "Complete Your Details",
                            systemImage: "qrcode",
                            description: Text("Please fill in your name and email address to generate your QR code.")
                        )
                        .frame(height: 300)
                    } else {
                        Image(uiImage: qrCodeUIImage)
                            .interpolation(.none)
                            .resizable()
                            .scaledToFit()
                            .clipShape(.rect(cornerRadius: 10))
                            .contextMenu {
                                let qrCodeImage = Image(uiImage: qrCodeUIImage)
                                
                                ShareLink(
                                    item: qrCodeImage,
                                    preview: SharePreview("My QR Code", image: qrCodeImage)
                                )
                            }
                    }
                }
                
            }
            .navigationTitle("Me")
            .onAppear(perform: updateQRCode)
            .onChange(of: name, updateQRCode)
            .onChange(of: emailAddress, updateQRCode)
        }
    }
    
    func updateQRCode() {
        qrCodeUIImage = generateQRcode(from: "\(name)\n\(emailAddress)")
    }
    
    func generateQRcode(from string: String) -> UIImage {
        qrCodeFilter.message = Data(string.utf8)
        
        if let outputImage = qrCodeFilter.outputImage {
            if let cgImage = ciContext.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgImage)
            }
        }
        
        return UIImage()
    }
}

#Preview {
    MeView()
}
