//
//  HomeView.swift
//  Okmanyok
//
//  Created by anevtelen MacBook-ja on 2026. 12. 22..
//

import SwiftUI
import PhotosUI

struct HomeView: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var images = [""]
    
    @AppStorage("savedImages") private var savedImagesData = "[]"
    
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
            Button {
                saveImage()
            } label: {
                Text("Okmány mentése")
                    .padding()
                    .foregroundColor(.white)
                    .background(.gray)
                    .cornerRadius(25)
            }
                        

            .onChange(of: selectedItem) {_,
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
    func saveImage() {
        guard let image = selectedImage,
              let data = image.jpegData(compressionQuality: 0.8) else {
            return
        }

        let fileName = UUID().uuidString + ".jpg"

        let url = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0].appendingPathComponent(fileName)

        do {
            try data.write(to: url)

            var images = (try? JSONDecoder().decode(
                [String].self,
                from: Data(savedImagesData.utf8)
            )) ?? []

            images.append(fileName)

            savedImagesData = String(
                data: try JSONEncoder().encode(images),
                encoding: .utf8
            ) ?? "[]"

        } catch {
            print("Mentési hiba: \(error)")
        }
    }


    
}

#Preview {
    HomeView()
}

    

