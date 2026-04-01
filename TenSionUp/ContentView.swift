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
        .overlay {
            if let index = selectedSpeakerIndex {
                Button {
                    selectedSpeakerID = nil
                } label: {
                    VStack {
                        Text(" 다 들 주 목 !")
                            .font(Font.title3)
                            .foregroundStyle(Color.black.opacity(0.7))
                            .padding(.top, 7)
                        
                        Text(speakers[index].name)
                            .font(Font.largeTitle)
                            .foregroundStyle(Color.black.opacity(0.7))
                            .bold()
                            .padding(.top, 3)
                        
                        Image(speakers[index].image)
                        
                        VStack {
                            // 시간 보여줌 State 변수
                            //            Text("\(showMinute) : \(showSecond)")
                            
                            Text(String(format: "%02d : %02d", speakers[index].time / 60, speakers[index].time % 60))
                                .font(Font.largeTitle)
                                .foregroundStyle(Color.black)
                            
                            switch speakers[index].timeState {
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
                    .background(Color.white) // .opacity(0.95)
                }
                
            }
            //         만약에 selectedSpeacker가 있으면
            //            여기다 그림을 그린다
        
        }
        .padding()
    }
    
    func startTimer() {
        guard let index = selectedSpeakerIndex else { return }
        
        speakers[index].timeState = .running
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            
//            guard let currentIndex = selectedSpeakerIndex else { return }
            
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
