import SwiftUI

struct QuizView: View {
    let topic: QuizTopic
    @State private var questions: [Question] = []
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswer: Int? = nil
    @State private var showExplanation = false
    @State private var correctAnswers = 0
    @State private var navigateToResult = false

    var body: some View {
        GeometryReader { geo in
            ScrollView {
                VStack(spacing: UIConst.vPad) {
                    if !questions.isEmpty {
                        // 問題番号表示
                        QuestionHeader(
                            currentIndex: currentQuestionIndex,
                            totalCount: questions.count
                        )

                        // 問題文
                        QuestionText(
                            text: questions[currentQuestionIndex].text
                        )

                        // 選択肢
                        ChoicesSection(
                            choices: questions[currentQuestionIndex].choices,
                            correctIndex: questions[currentQuestionIndex].correct,
                            selectedAnswer: $selectedAnswer,
                            showExplanation: $showExplanation
                        )

                        // 正解・不正解表示と解説
                        if showExplanation {
                            ExplanationSection(
                                isCorrect: selectedAnswer == questions[currentQuestionIndex].correct,
                                explanation: questions[currentQuestionIndex].explanation,
                                isLastQuestion: currentQuestionIndex == questions.count - 1,
                                nextAction: nextQuestion
                            )
                        }
                    }
                }
                .frame(maxWidth: UIConst.maxContentWidth)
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
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(topic.title)
        .navigationBarBackButtonHidden(false)
        .onAppear {
            loadQuestions()
        }
        .background(
            NavigationLink(
                destination: ResultView(topic: topic, correctAnswers: correctAnswers, totalQuestions: questions.count),
                isActive: $navigateToResult,
                label: { EmptyView() }
            )
        )
    }

    private func loadQuestions() {
        questions = QuizRepository.shared.loadQuestions(for: topic)
    }

    private func nextQuestion() {
        if let selected = selectedAnswer, selected == questions[currentQuestionIndex].correct {
            correctAnswers += 1
        }

        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            selectedAnswer = nil
            showExplanation = false
        } else {
            navigateToResult = true
        }
    }
}

// MARK: - 問題番号ヘッダー
struct QuestionHeader: View {
    let currentIndex: Int
    let totalCount: Int

    var body: some View {
        HStack {
            Text("第\(currentIndex + 1)問")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.black)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer()
            Text("\(currentIndex + 1) / \(totalCount)")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.black)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(UIConst.hPad)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: UIConst.corner)
                .fill(Color.white.opacity(0.9))
        )
    }
}

// MARK: - 問題文
struct QuestionText: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(.black)
            .lineLimit(3)
            .minimumScaleFactor(0.8)
            .multilineTextAlignment(.leading)
            .padding(UIConst.hPad)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: UIConst.corner)
                    .fill(Color.white.opacity(0.9))
            )
    }
}

// MARK: - 選択肢セクション
struct ChoicesSection: View {
    let choices: [String]
    let correctIndex: Int
    @Binding var selectedAnswer: Int?
    @Binding var showExplanation: Bool

    var body: some View {
        VStack(spacing: 10) {
            ForEach(0..<choices.count, id: \.self) { index in
                ChoiceButton(
                    choice: choices[index],
                    label: ["A.", "B.", "C.", "D.", "E.", "F."][index],
                    index: index,
                    correctIndex: correctIndex,
                    selectedAnswer: $selectedAnswer,
                    showExplanation: $showExplanation
                )
            }
        }
    }
}

// MARK: - 選択肢ボタン
struct ChoiceButton: View {
    let choice: String
    let label: String
    let index: Int
    let correctIndex: Int
    @Binding var selectedAnswer: Int?
    @Binding var showExplanation: Bool

    private var backgroundColor: Color {
        if showExplanation {
            if index == correctIndex {
                return Color.green.opacity(0.3)
            } else if index == selectedAnswer {
                return Color.red.opacity(0.3)
            }
        }
        return Color.white
    }

    var body: some View {
        Button(action: {
            if selectedAnswer == nil {
                selectedAnswer = index
                showExplanation = true
            }
        }) {
            HStack(alignment: .top, spacing: 12) {
                Text(label)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.9)
                Text(choice)
                    .font(.system(size: 17))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                Spacer()
            }
            .padding(UIConst.hPad)
            .frame(maxWidth: .infinity, minHeight: UIConst.buttonHeight, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
            )
        }
        .disabled(selectedAnswer != nil)
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - 解説セクション
struct ExplanationSection: View {
    let isCorrect: Bool
    let explanation: String
    let isLastQuestion: Bool
    let nextAction: () -> Void

    var body: some View {
        VStack(spacing: UIConst.vPad) {
            // 正解・不正解表示
            Text(isCorrect ? "正解！" : "不正解")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(isCorrect ? .black : .red)
                .lineLimit(1)
                .minimumScaleFactor(0.9)

            // 解説
            Text(explanation)
                .font(.system(size: 16))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .minimumScaleFactor(0.8)
                .padding(UIConst.hPad)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: UIConst.corner)
                        .fill(Color.white.opacity(0.9))
                )

            // 次へボタン
            Button(action: nextAction) {
                Text(isLastQuestion ? "結果を見る" : "次の問題")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.9)
                    .frame(maxWidth: .infinity, minHeight: UIConst.buttonHeight)
                    .background(
                        RoundedRectangle(cornerRadius: UIConst.corner)
                            .fill(Color(red: 0.2, green: 0.4, blue: 0.8))
                    )
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
}

