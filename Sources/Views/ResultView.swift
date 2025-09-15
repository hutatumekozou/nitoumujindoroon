import SwiftUI

struct ResultView: View {
    let topic: QuizTopic
    let correctAnswers: Int
    let totalQuestions: Int
    @Environment(\.dismiss) private var dismiss
    @Environment(\.presentationMode) var presentationMode
    
    private var scorePercentage: Double {
        Double(correctAnswers) / Double(totalQuestions) * 100
    }
    
    private var resultMessage: String {
        switch scorePercentage {
        case 100:
            return "満点です！おめでとうございます！\nこの調子なら学科試験もきっと大丈夫です。"
        case 90..<100:
            return "ほぼ満点です！あと1問でしたね。\n次のクイズでは満点を目指しましょう！"
        case 80..<90:
            return "あと少しで満点です！\n素晴らしい結果ですね。このまま満点を目指しましょう！"
        case 70..<80:
            return "とても良い感じです！\n合格ラインもきっと見えてきましたね。自信を持って進んでいきましょう！"
        case 60..<70:
            return "半分以上正解です！\nこの調子で知識をどんどん増やしていきましょう！"
        case 50..<60:
            return "半分正解です！素晴らしい！\nここからはさらに正答率を上げていきましょう！"
        case 40..<50:
            return "あと一歩！半分の正解までもう少しです。\nこの調子で頑張りましょう！"
        case 30..<40:
            return "もう少し頑張りましょう！\n諦めずに勉強を続ければ必ず上達します！"
        case 20..<30:
            return "惜しい！あと少しです。\nまずは30%を目指して頑張りましょう！"
        case 10..<20:
            return "1歩ずつ進んでいきましょう！\n合格への第一歩を踏み出しました。この調子で続けていきましょう！"
        default: // 0..<10
            return "大丈夫！まだ始まったばかりです。\n一緒に頑張っていきましょう！"
        }
    }
    
    private var illustrationColor: Color {
        switch scorePercentage {
        case 81...100:
            return Color.green
        case 61...80:
            return Color.blue
        case 41...60:
            return Color.orange
        case 21...40:
            return Color.purple
        default: // 0-20%
            return Color.pink
        }
    }
    
    var body: some View {
        ZStack {
            // 背景画像
            Image("BackgroundSky")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // タイトル
                Text("クイズ結果")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                // トピック名
                Text(topic.title)
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                
                // スコア表示
                VStack(spacing: 15) {
                    Text("\(correctAnswers) / \(totalQuestions)")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.black)
                    
                    Text(String(format: "%.0f%%", scorePercentage))
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(20)
                
                // イラストと激励メッセージエリア
                VStack(spacing: 15) {
                    // メッセージ
                    Text(resultMessage)
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)

                    // ドローンのイラスト
                    VStack(spacing: 10) {
                        // ドローン本体
                        ZStack {
                            // プロペラ
                            HStack(spacing: 80) {
                                Circle()
                                    .stroke(Color.gray, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                                Circle()
                                    .stroke(Color.gray, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                            }
                            .offset(y: -20)

                            HStack(spacing: 80) {
                                Circle()
                                    .stroke(Color.gray, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                                Circle()
                                    .stroke(Color.gray, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                            }
                            .offset(y: 20)

                            // 本体
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white)
                                .frame(width: 100, height: 40)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(Color.gray, lineWidth: 2)
                                )

                            // カメラ
                            Circle()
                                .fill(Color.black)
                                .frame(width: 20, height: 20)
                                .offset(y: 15)
                        }

                        // コントローラー
                        VStack(spacing: 5) {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.orange.opacity(0.3))
                                .frame(width: 120, height: 60)
                                .overlay(
                                    VStack {
                                        HStack {
                                            Circle()
                                                .fill(Color.gray)
                                                .frame(width: 8, height: 8)
                                            Circle()
                                                .fill(Color.gray)
                                                .frame(width: 8, height: 8)
                                        }
                                        .padding(.top, 5)

                                        HStack(spacing: 15) {
                                            Circle()
                                                .stroke(Color.gray, lineWidth: 1)
                                                .frame(width: 15, height: 15)
                                            Circle()
                                                .stroke(Color.gray, lineWidth: 1)
                                                .frame(width: 15, height: 15)
                                        }
                                    }
                                )

                            // 手のイラスト
                            HStack(spacing: -10) {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.orange.opacity(0.7))
                                    .frame(width: 30, height: 20)
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.orange.opacity(0.7))
                                    .frame(width: 30, height: 20)
                            }
                            .offset(y: -5)
                        }
                    }
                    .frame(width: 200, height: 200)
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(20)
                .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 2)
                
                Spacer()
                
                // ボタン
                Button(action: {
                    // 広告表示後に自動的に初期画面に戻る
                    AdsManager.shared.showInterstitialAndReturnToRoot()
                }) {
                    Text("最初に戻る")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color(red: 0.2, green: 0.4, blue: 0.8))
                        .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationBarHidden(true)
        .onAppear {
            // 広告のプリロード
            AdsManager.shared.preload()
        }
    }
}