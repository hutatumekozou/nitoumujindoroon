import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            GeometryReader { geo in
                ScrollView {
                    VStack(spacing: UIConst.vPad) {
                        // タイトルカード
                        TitleCard()

                        // カテゴリグリッド
                        CategoryGrid()
                    }
                    .frame(maxWidth: UIConst.maxContentWidth)   // 横伸び防止
                    .padding(.horizontal, UIConst.hPad)
                    .padding(.vertical, UIConst.vPad)
                    .padding(.top, 8)
                    .padding(.bottom, 8)
                }
                .frame(maxWidth: .infinity, minHeight: geo.size.height)
                .background(
                    // 背景画像
                    Image("BackgroundSky")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .ignoresSafeArea()
                )
            }
            .navigationBarHidden(true)
            .onAppear {
                AdsManager.shared.preload()
            }
        }
    }
}

// MARK: - タイトルカード
struct TitleCard: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("二等無人航空機\n操縦士（2級）")
                .font(.system(size: 28, weight: .bold))      // 既存の雰囲気そのまま
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .minimumScaleFactor(0.7)

            Text("問題集")
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(.horizontal, UIConst.hPad)
        .padding(.vertical, UIConst.vPad)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: UIConst.corner)
                .fill(Color.white.opacity(0.9))
        )
    }
}

// MARK: - カテゴリグリッド
struct CategoryGrid: View {
    private let columns = [
        GridItem(.flexible(minimum: 150), spacing: 12),
        GridItem(.flexible(minimum: 150), spacing: 12)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(QuizTopic.allCases) { topic in
                NavigationLink(destination: QuizView(topic: topic)) {
                    Text(topic.title)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.2, green: 0.4, blue: 0.8))
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                        .minimumScaleFactor(0.85)
                        .frame(maxWidth: .infinity, minHeight: UIConst.buttonHeight, alignment: .leading)
                        .padding(UIConst.hPad)
                        .background(
                            RoundedRectangle(cornerRadius: UIConst.corner)
                                .fill(Color.white)
                                .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
                        )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

