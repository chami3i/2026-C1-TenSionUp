//
//  ContentView.swift
//  TenSionUp
//
//  Created by chaem on 3/25/26.
//

import SwiftUI


struct ContentView: View {
    @State private var speakers: [Speaker] = [
        Speaker(name: "CHAEM", image: "chaem"),
        Speaker(name: "BARA", image: "bara"),
        Speaker(name: "MOO", image: "moo"),
        Speaker(name: "NEEKO", image: "neeko"),
    ]
    
    @State private var selectedSpeakerID: UUID? = nil
    var selectedSpeakerIndex: Int? {
        guard let selectedSpeakerID else { return nil }
        return speakers.firstIndex{ $0.id == selectedSpeakerID }
    }
            
//    @State var isRunning: Bool = false
//    @State var initStart: Bool = true
    
        var totalSeconds = 720
        var remaining: Int {
            totalSeconds - pastSeconds
        }
        var originMinute: Int {
            remaining / 60
        }
        var originSecond: Int {
            remaining % 60
        }
    
    @State var pastSeconds = 0
//    @State var showMinute: Int = 3 // TODO: totalSeconds / 60
//    @State var showSecond: Int = 0
    @State var timer: Timer? = nil
    
    @State private var showModal = false
    
    var body: some View {
        VStack {
            Divider()
            
            Text("텐션업 텐션 올리기 대책 회의")
                .fontWeight(.light)
            
            Divider()
            
            HStack {
                Image(systemName: "recordingtape.circle.fill")
                    .foregroundStyle(Color(.systemRed))
                Text("REC")
                
                Text("녹음 중 ...")
                    .fontWeight(.light)
            }
            
            Divider()
            
            Spacer()
            
            Text("전체 회의 남은 시간")
                .padding(.bottom, 1)
            
            Text(String(format: "%02d : %02d", originMinute, originSecond))
                .font(Font.largeTitle)
                .foregroundStyle(Color.black)
                .padding(.bottom, 10)
            
//            Text("지금 말하고 있는 사람")
            
//            GridView()
            let columns = [
                GridItem(.flexible()),
                GridItem(.flexible())
            ]
            
            VStack {
                LazyVGrid(columns: columns) {
                    ForEach(speakers, id: \.id) { speaker in
                        Button {
                            withAnimation {
                                selectedSpeakerID = speaker.id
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
            }
            
            // SelectedSpeakerView 로 넘겨주기
            if let index = selectedSpeakerIndex {
                SelectedSpeakerView(
                    speaker: $speakers[index],
                    selectedSpeakerID: $selectedSpeakerID,
                    startTimer: startTimer,
                    pauseTimer: pauseTimer
                )
            }
            
            if selectedSpeakerID == nil {
                
                Text("말할 사람을 선택해주세요 !")
                    .padding(10)
                
                Button {
                    self.showModal = true
                } label: {
                        Label(" 회의 끝내기", systemImage: "arrowshape.right.circle")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                        }
                        .buttonStyle(.bordered)
                        .padding(.top, 20)
                        .sheet(isPresented: self.$showModal) {
                            ResultView(speakerData: speakers)
                        }
            }
            
            Spacer()
            
            }
    }
    
    func startTimer() {
        guard let index = selectedSpeakerIndex else { return }
        
        speakers[index].timeState = .running
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                        
            if speakers[index].time > 0 {
                speakers[index].time -= 1
                pastSeconds += 1
            
                for i in speakers.indices {
                    if i == index {
                        speakers[i].speakingSeconds += 1
                    } else {
                        speakers[i].listeningSeconds += 1
                    }
                }

            } else {
                speakers[index].timeState = .ended
                guard let t = timer else {return}
                t.invalidate()
                timer = nil
            }
        }
    }
    
    func pauseTimer() {
        if let index = selectedSpeakerIndex {
            speakers[index].timeState = .paused
        }
        
        timer?.invalidate()
        timer = nil
    }
    
}

#Preview {
    ContentView()
}
