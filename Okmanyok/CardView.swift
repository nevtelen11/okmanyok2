//
//  CardView.swift
//  Okmanyok
//
//  Created by anevtelen MacBook-ja on 2026. 12. 22..
//

import SwiftUI

struct CardView: View {

    @AppStorage("savedImages")
    private var savedImagesData = "[]"
    
    private var savedImages: [String] {
        (try? JSONDecoder().decode(
            [String].self,
            from: Data(savedImagesData.utf8)
        )) ?? []
    }
    @State private var selectedImageName: String? = nil

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                if savedImages.isEmpty {
                    ContentUnavailableView(
                        "Nincs mentett okmány",
                        systemImage: "doc.text.image",
                        description: Text("Az elmentett képeid itt jelennek meg.")
                    )
                } else {
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(savedImages, id: \.self) { name in
                            let url = FileManager.default.urls(
                                for: .documentDirectory,
                                in: .userDomainMask
                            )[0].appendingPathComponent(name)

                            VStack {
                                if let image = UIImage(contentsOfFile: url.path) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 150)
                                        .clipShape(
                                            RoundedRectangle(cornerRadius: 12)
                                        )
                                        .onTapGesture {
                                            selectedImageName = name
                                        }
                                }

                                Button(role: .destructive) {
                                    deleteImage(name)
                                } label: {
                                    Label("Törlés", systemImage: "trash")
                                }
                            }
                        }
                    }
                    
                    .padding()
                }
                
            }
            
            
            .navigationTitle("Mentett okmányok")
            .fullScreenCover(item: Binding(
                get: {
                    selectedImageName.map { ImageItem(name: $0) }
                },
                set: { selectedImageName = $0?.name }
            )) { item in
                let url = FileManager.default.urls(
                    for: .documentDirectory,
                    in: .userDomainMask
                )[0].appendingPathComponent(item.name)

                if let image = UIImage(contentsOfFile: url.path) {
                    ZStack {
                        Color.black.ignoresSafeArea()

                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .padding()

                        VStack {
                            HStack {
                                Spacer()
                                Button("Bezárás") {
                                    selectedImageName = nil
                                }
                                .padding()
                                .foregroundStyle(.white)
                            }
                            Spacer()
                        }
                    }
                }
            }
        }
    }
    private struct ImageItem: Identifiable{
        let name: String
        var id: String { name }
    }
    
    func deleteImage(_ name: String) {
        let url = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0].appendingPathComponent(name)

        do {
            try FileManager.default.removeItem(at: url)

            var images = savedImages
            images.removeAll { $0 == name }

            savedImagesData = String(
                data: try JSONEncoder().encode(images),
                encoding: .utf8
            ) ?? "[]"

        } catch {
            print("Törlési hiba: \(error)")
        }
    }
    
}
