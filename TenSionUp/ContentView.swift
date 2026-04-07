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
    @State private var showAlert = false
    
    var body: some View {
        NavigationStack {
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
                        // 원래 코드 speakers 로 받으면 Binding 전달 안 됨
                        ForEach(speakers.indices, id: \.self) { index in
                            let speaker = speakers[index]
                            NavigationLink {
                                SelectedSpeakerView(
                                    speaker: $speakers[index],
                                    speakers: $speakers,
                                    pastSeconds: $pastSeconds,
                                    index: index
                                )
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
                                .padding(16)
                                .frame(maxWidth: .infinity)
                                //.background { Color.gray.opacity(0.2) }
                                
                            }
                            
                        }
                    }
                    .padding(.horizontal, 16)
                }
                
                if selectedSpeakerID == nil {
                    
                    Text("말할 사람을 선택해주세요 !")
                        .padding(10)
                    
                    Button {
                        showAlert = true
                    } label: {
                        Label(" 회의 끝내기", systemImage: "arrowshape.right.circle")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                    }
                    .buttonStyle(.bordered)
                    .padding(.top, 15)
                    .sheet(isPresented: self.$showModal, onDismiss: {
                        resetSpeakerData()
                    }) {
                        NavigationStack{
                            ResultView(speakerData: speakers)
                        }
                    }
                    .alert("회의를 종료하고 결과를 보시겠습니까?", isPresented: $showAlert) {
                        Button("회의 재개하기", role: .cancel) { }
                        Button("결과 보기", role: .destructive) {
                            self.showModal = true
                        }
                    }
                }
                
                Spacer()
                
            }
        }
    }
    
    func resetSpeakerData() {
        speakers = [
            Speaker(name: "CHAEM", image: "chaem"),
            Speaker(name: "BARA", image: "bara"),
            Speaker(name: "MOO", image: "moo"),
            Speaker(name: "NEEKO", image: "neeko")
        ]
        selectedSpeakerID = nil
        pastSeconds = 0
    }
    
}

#Preview {
    ContentView()
}
