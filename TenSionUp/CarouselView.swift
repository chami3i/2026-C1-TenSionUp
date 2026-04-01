//
//  Carousel.swift
//  TenSionUp
//
//  Created by chaem on 3/26/26.
//

import SwiftUI

struct CarouselView: View {
    let images = [ "chaem", "bara", "moo", "soong"]
    
    let speakers: [Speaker] = [
        Speaker(name: "챔", image: "chaem"),
        Speaker(name: "Bara", image: "bara"),
        Speaker(name: "Moo", image: "moo"),
        Speaker(name: "Soong", image: "soong"),
    ]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 50) {
                ForEach(speakers, id: \.id) { speaker in
                    VStack {
                        Text(speaker.name)
                            .font(Font.largeTitle)
                            .bold()
                        
                        Image(speaker.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 200, height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
//                            .background { Color.pink.opacity(0.1) }
                            .containerRelativeFrame(.horizontal)
                    }
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.viewAligned)
    }
}

#Preview {
    CarouselView()
}

