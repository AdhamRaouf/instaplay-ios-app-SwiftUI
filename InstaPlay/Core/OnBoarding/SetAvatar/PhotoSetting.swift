//
//  PhotoSetting.swift
//  InstaPlay
//
//  Created by Adham Raouf on 18/01/2026.
//

import SwiftUI
import PhotosUI


//struct PhotoSetting: View {
//    private let avatars = ["BOY", "BOY_CHILD", "GIRL", "GIRL_CHILD", "GIRL_WITH_HIJAB"]
//    @State var selectedAvatar: String = "BOY"
//    var body: some View {
//        GeometryReader { geo in
//            VStack(spacing: 50) {
//                Text("Final Step , Set your Avatar")
//                    .padding(.top)
//                    .font(.title2)
//
//                Image(selectedAvatar)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(width: selectedAvatar == "BOY" ? geo.size.width / 5 : geo.size.width / 6 ,
//                           height: selectedAvatar == "BOY" ? 100 : 80)
//
//
//
//                HStack(alignment: .center) {
//                    Spacer()
//                    ForEach(avatars, id: \.self) { avatar in
//                        if avatar == "BOY" {
//                            Image(avatar)
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: geo.size.width / 5, height: 100)
//
//                        } else {
//                            Image(avatar)
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: geo.size.width / 6, height: 80)
//                        }
//                    }
//                    Spacer()
//                }
//
//
//                Text("OR")
//                    .padding()
//                    .bold()
//                    .font(.title3)
//
//                Button {
//
//                } label: {
//                    Text("Upload Photo".uppercased())
//                        .font(.title3)
//                        .defultButton(geo: geo, isButtonEnabled: false)
//
//                }
//                .buttonStyle(PressableButtonStyle())
//
//
//
//
//            }
//        }
//
//
//    }
//}




struct PhotoSetting: View {
    private let avatars = ["BOY", "BOY_CHILD", "GIRL", "GIRL_CHILD", "GIRL_WITH_HIJAB"]
    
    // First image selected by default
    @State private var selectedAvatar: String = "BOY"
    @State private var selectedImage: UIImage? = nil
    @State private var pickedItem: PhotosPickerItem? = nil
    @State private var imageLoadingTask: Task<Void, Never>? = nil
    
    
    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 50) {
                
                Text("Final Step , Set your Avatar")
                    .padding(.top)
                    .font(.title2)
                
                // MARK: - Selected Avatar Preview
                
                Group {
                    if let image = selectedImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                        
                    } else {
                        Image(selectedAvatar)
                            .resizable()
                            .scaledToFit()
                        
                    }
                }
                .frame(
                    width: geo.size.width / 5,
                    height: 100
                )
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color(constants.customGreenColor), lineWidth: 2)
                )
                
                
                
                
                // MARK: - Avatar Picker
                HStack {
                    Spacer()
                    
                    ForEach(avatars, id: \.self) { avatar in
                        Image(avatar)
                            .resizable()
                            .scaledToFit()
                            .frame(
                                width: avatar == selectedAvatar ? 80 : 70,
                                height: avatar == selectedAvatar ? 80 : 70
                            )
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(
                                        selectedAvatar == avatar ? Color(constants.customGreenColor) : Color.clear,
                                        lineWidth: 2
                                    )
                            )
                            .onTapGesture {
                                withAnimation(.easeInOut) {
                                    selectedAvatar = avatar
                                    selectedImage = nil
                                    
                                }
                            }
                    }
                    
                    Spacer()
                }
                
                Text("OR")
                    .bold()
                    .font(.title3)
                
                PhotosPicker(
                    selection: $pickedItem,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    Text("UPLOAD PHOTO")
                        .font(.title3)
                        .defultButton(geo: geo, isButtonEnabled: false)
                }
                .onChange(of: pickedItem) { _, newItem in
                    guard let newItem else { return }
                    
                    // Cancel previous loading
                    imageLoadingTask?.cancel()
                    
                    imageLoadingTask = Task { @MainActor in
                        if let data = try? await newItem.loadTransferable(type: Data.self),
                           let uiImage = UIImage(data: data) {
                            
                            selectedImage = uiImage
                            selectedAvatar = ""
                            pickedItem = nil // ✅ VERY IMPORTANT
                        }
                    }
                }
            }
        }
    }
}





#Preview {
    PhotoSetting()
}
