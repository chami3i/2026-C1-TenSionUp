//
//  GridView.swift
//  TenSionUp
//
//  Created by chaem on 3/30/26.
//

import SwiftUI

struct GridView: View {
    let speakers: [Speaker] = [
        Speaker(name: "CHAEM", image: "chaem"),
        Speaker(name: "BARA", image: "bara"),
        Speaker(name: "MOO", image: "moo"),
        Speaker(name: "SOONG", image: "soong"),
    ]
    
    @State private var selectedSpeaker: Speaker? = nil
    
    var body: some View {
        
        let columns = [
            GridItem(.flexible()),
            GridItem(.flexible())
        ]
        
        LazyVGrid(columns: columns) {
            ForEach(speakers, id: \.id) { speaker in
                Button {
                    withAnimation {
                        selectedSpeaker = speaker
                    }
                    
                } label: {
                    VStack {
                        Text(speaker.name)
                            .foregroundStyle(Color.black.opacity(0.7))
                            .font(Font.title)
                            .bold()
                        
                        Image(speaker.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
//                        .background { Color.gray.opacity(0.2) }
                }
                
            }
        }
        .overlay {
            if let ss = selectedSpeaker {
                Button {
//                    withAnimation {
                        selectedSpeaker = nil
//                    }
                    
                } label: {
                    VStack {
                        Text(ss.name)
                            .font(Font.largeTitle)
                            .foregroundStyle(Color.black.opacity(0.7))
                            .bold()
                        
                        Image(ss.image)
                    }
                    .background(Color.white.opacity(0.95))
                }
                
            }
//         만약에 selectedSpeacker가 있으면
//            여기다 그림을 그린다
            
        }
    }
}

#Preview {
    GridView()
}
