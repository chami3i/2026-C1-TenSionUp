//
//  SelectedSpeaker.swift
//  TenSionUp
//
//  Created by chaem on 4/1/26.
//

import SwiftUI

struct SelectedSpeakerView : View {
    @Environment(\.dismiss) var dismiss
    @Binding var speaker: Speaker
    @Binding var speakers: [Speaker]
    @Binding var pastSeconds: Int
    let index: Int
    @State private var timer: Timer? = nil
    
//    let startTimer: () -> Void
//    let pauseTimer: () -> Void
    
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
        
                Image(speaker.image)
            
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
                    Text("Time's UP !")
                        .font(Font.title2)
                        .bold()
                        .foregroundStyle(.red)
                        .frame(width: 120)
                        .padding(8)
                }
            }
        }
        .onDisappear {
            stopTimerOnExit()
        }
    }
    
    func startTimer() {
        
        speaker.timeState = .running
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                        
            if speaker.time > 0 {
                speaker.time -= 1
                pastSeconds += 1
            
                for i in speakers.indices {
                    if i == index {
                        speakers[i].speakingSeconds += 1
                    } else {
                        speakers[i].listeningSeconds += 1
                    }
                }

            } else {
                speaker.timeState = .ended
                guard let t = timer else {return}
                t.invalidate()
                timer = nil
            }
        }
    }
    
    func pauseTimer() {
        timer?.invalidate()
        timer = nil
        speaker.timeState = .paused
    }
    
    func stopTimerOnExit() {
        timer?.invalidate()
        timer = nil
        
        if speaker.timeState == .running && speaker.time > 0 {
            speaker.timeState = .paused
        }
    }
    
}
