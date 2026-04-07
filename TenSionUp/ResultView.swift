//
//  ResultView.swift
//  TenSionUp
//
//  Created by chaem on 3/30/26.
//

import SwiftUI
import Charts

struct ResultView: View {
    let speakerData : [Speaker]
    let checklistItems: [String] = [
        "혼자서 대화를 독점하지 않는다.",
        "말하는 이와 시선을 맞춘다. (eye-contact)",
        "듣는 척 하지 않고 집중해서 경청한다."
    ]
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Divider()
            
            Text("텐션업 텐션 올리기 대책 회의")
                .fontWeight(.light)
            
            Divider()
            
            HStack {
                Image(systemName: "recordingtape.circle.fill")
                    .foregroundStyle(Color(.black))
                Text("REC")
                
                Text("녹음 완료 !")
                    .fontWeight(.light)
            }
            
            Divider()
            
            Text("수고하셨습니다!")
                .font(Font.title3)
                .bold()
                .padding(.top, 30)
            
            Text("오늘의 BEST 경청 PICK !")
                .font(Font.title3)
                .bold()
                .padding(20)
            
            HStack {
                VStack {
                    ForEach(speakerData) { speaker in
                        Image(speaker.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 55, height: 55)
                            .padding(.vertical, 10)
                    }
                }
                
                Chart {
                    ForEach(speakerData) { data in
                        BarMark(
                            x: .value("시간", data.listeningSeconds),
                            y: .value("사람", data.name)
                        )
                        .annotation(position: .trailing) {
                            Text(formatTime(data.listeningSeconds))
                                .font(.caption)
                        }
                    }
                }
                .chartXAxis {
                    AxisMarks { value in
                        AxisValueLabel {
                            if let seconds = value.as(Int.self) {
                                Text(formatTime(seconds))
                            }
                        }
                    }
                }
                .padding(.vertical, 20)
            }
            .padding(.horizontal, 16)
            
            Text("오늘의 경청 CHECKLIST !")
                .font(Font.title3)
                .bold()
                .padding(.bottom, 20)
            
            VStack(alignment: .leading, spacing: 5) {
                ForEach(checklistItems, id: \.self) { item in
                    HStack {
                        CheckboxButton()
                        
                        Text(item)
                            .font(Font.ChosunGs)
                            .foregroundStyle(Color.black)
                    }
                }
            }
            .padding(.bottom, 20)
            
            Spacer()
            
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "x.circle")
                }
            }
        }
    }
    
    func formatTime(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }
}

#Preview {
    ResultView(speakerData: [
        Speaker(name: "CHAEM", image: "chaem", speakingSeconds: 120, listeningSeconds: 70),
        Speaker(name: "BARA", image: "bara", speakingSeconds: 120, listeningSeconds: 100),
        Speaker(name: "MOO", image: "moo", speakingSeconds: 120, listeningSeconds: 50),
        Speaker(name: "SOONG", image: "soong", speakingSeconds: 120, listeningSeconds: 10),]
    )
}
