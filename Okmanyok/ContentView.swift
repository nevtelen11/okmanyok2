//
//  ContentView.swift
//  Okmanyok
//
//  Created by anevtelen MacBook-ja on 2026. 12. 15..
//

import SwiftUI
import PhotosUI

struct ContentView: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var images = [""]
    var body: some View {
        VStack {
        //owertzuo
            if let selectedImage = selectedImage {
                Image(uiImage: selectedImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(25)
            }else{
                Text("Nincs kivalasztva okmany")
                    .foregroundStyle(.gray)
                    .padding()
            }
            
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ){
                Text("Valassz okmanyt")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(25)
            }
            Button(action: {}) {
                            Text("Okmany mentese")
                                .padding()
                                .foregroundColor(.white)
                                .background(.gray)
                                .cornerRadius(25)
                                .frame(height: 100)
                        }

            .onChange(of: selectedItem) {
                newItem in
                if let newItem = newItem {
                    Task{
                        if let data = try? await newItem.loadTransferable(type: Data.self) ,
                           let image = UIImage(data: data) {
                            selectedImage = image
                        }
                    }
                    
                }
            }
        }
        .padding()
    }
    
}

#Preview {
    ContentView()
}
