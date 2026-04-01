//
//  SelectedSpeaker.swift
//  TenSionUp
//
//  Created by chaem on 4/1/26.
//

import SwiftUI

struct SelectedSpeakerView : View {
    @Binding var speaker: Speaker
    @Binding var selectedSpeakerID: UUID?
    
    let startTimer: () -> Void
    let pauseTimer: () -> Void
    
    var body: some View {
        VStack {
            
            Text(" 다 들 주 목 !")
                .font(Font.title3)
                .foregroundStyle(Color.black.opacity(0.7))
                .padding(.top, 7)
            
            Text(speaker.name)
                .font(Font.largeTitle)
                .foregroundStyle(Color.black.opacity(0.7))
                .bold()
                .padding(.top, 3)
            
            Button {
                selectedSpeakerID = nil
            } label: {
                VStack {
                    Image(speaker.image)
                }
            }
            
            Text(String(format: "%02d : %02d", speaker.time / 60, speaker   .time % 60))
                .font(Font.largeTitle)
                .foregroundStyle(Color.black)
            
            switch speaker.timeState {
            case .notStarted:
                Button {
                    startTimer()
                } label: {
                    Label("Start", systemImage: "play.fill")
                        .font(Font.title2)
                }
                .buttonStyle(.borderedProminent)
            case .running:
                HStack {
                    Button {
                        pauseTimer()
                    } label: {
                        Label("Pause", systemImage: "pause.fill")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                            .frame(width: 120)
                    }
                    .buttonStyle(.bordered)
                }
            case .paused:
                HStack {
                    Button {
                        startTimer()
                    } label: {
                        Label("Restart", systemImage: "play.fill")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                            .frame(width: 120)
                    }
                    .buttonStyle(.bordered)
                }
            case .ended:
                VStack {
                    Button {
                        selectedSpeakerID = nil
                    } label: {
                        Label("돌아가기", systemImage: "arrowshape.turn.up.backward.fill")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                            .frame(width: 120)
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
    }
}
