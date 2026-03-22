import SwiftUI

struct QuizView: View {
    let city: City
    @State private var selectedQuestion: Question?
    @State private var showResult = false
    @State private var selectedOption: Option?
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()
            
            if let question = selectedQuestion {
                QuestionDetailView(
                    question: question,
                    onBack: { selectedQuestion = nil },
                    cityName: city.name
                )
            } else {
                VStack(spacing: 20) {
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "arrow.left")
                                .font(.title2)
                                .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                        }
                        Spacer()
                        Text(city.name)
                            .font(.custom("STXingkai", size: 32))
                            .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                        Spacer()
                        Color.clear.frame(width: 30)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    Text("选择题目开始闯关")
                        .font(.custom("STKaiti", size: 18))
                        .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                    
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                            ForEach(city.questions) { question in
                                QuestionCard(question: question) {
                                    selectedQuestion = question
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct QuestionCard: View {
    let question: Question
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.85, green: 0.82, blue: 0.75))
                    
                    Image(systemName: "scroll.fill")
                        .font(.system(size: 40))
                        .foregroundColor(Color(red: 0.5, green: 0.45, blue: 0.4))
                }
                .frame(height: 100)
                
                Text(question.title)
                    .font(.custom("STKaiti", size: 16))
                    .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                    .multilineTextAlignment(.center)
            }
            .padding(10)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.92, green: 0.9, blue: 0.85))
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
            )
        }
    }
}

struct QuestionDetailView: View {
    let question: Question
    let onBack: () -> Void
    let cityName: String
    @State private var selectedOption: Option?
    @State private var showResult = false
    @State private var answered = false
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Button(action: onBack) {
                    Image(systemName: "arrow.left")
                        .font(.title2)
                        .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                }
                Spacer()
                Text(cityName)
                    .font(.custom("STXingkai", size: 28))
                    .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                Spacer()
                Color.clear.frame(width: 30)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            ScrollView {
                VStack(spacing: 20) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(red: 0.88, green: 0.85, blue: 0.8))
                        
                        Image(systemName: "photo.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Color(red: 0.5, green: 0.45, blue: 0.4))
                    }
                    .frame(height: 200)
                    .padding(.horizontal, 20)
                    
                    Text(question.title)
                        .font(.custom("STXingkai", size: 24))
                        .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                    
                    Text(question.description)
                        .font(.custom("STKaiti", size: 18))
                        .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                    
                    VStack(spacing: 15) {
                        ForEach(question.options) { option in
                            OptionButton(
                                option: option,
                                isSelected: selectedOption?.id == option.id,
                                isAnswered: answered,
                                action: {
                                    if !answered {
                                        selectedOption = option
                                        answered = true
                                        showResult = true
                                    }
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    if showResult, let option = selectedOption {
                        VStack(spacing: 10) {
                            Text(option.isCorrect ? "回答正确！" : "回答错误")
                                .font(.custom("STXingkai", size: 28))
                                .foregroundColor(option.isCorrect ? Color(red: 0.2, green: 0.6, blue: 0.3) : Color(red: 0.7, green: 0.2, blue: 0.2))
                            
                            if !option.isCorrect, let correctOption = question.options.first(where: { $0.isCorrect }) {
                                Text("正确答案：\(correctOption.text)")
                                    .font(.custom("STKaiti", size: 18))
                                    .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(red: 0.94, green: 0.92, blue: 0.88))
                        )
                        .padding(.horizontal, 20)
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

struct OptionButton: View {
    let option: Option
    let isSelected: Bool
    let isAnswered: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(option.text)
                    .font(.custom("STKaiti", size: 18))
                    .foregroundColor(
                        isAnswered ? (option.isCorrect ? Color(red: 0.2, green: 0.6, blue: 0.3) : (isSelected ? Color(red: 0.7, green: 0.2, blue: 0.2) : Color(red: 0.3, green: 0.25, blue: 0.2))) : Color(red: 0.3, green: 0.25, blue: 0.2)
                    )
                    .multilineTextAlignment(.leading)
                Spacer()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        isAnswered ? (option.isCorrect ? Color(red: 0.8, green: 0.95, blue: 0.85) : (isSelected ? Color(red: 0.98, green: 0.85, blue: 0.85) : Color(red: 0.9, green: 0.88, blue: 0.82))) : (isSelected ? Color(red: 0.85, green: 0.82, blue: 0.75) : Color(red: 0.9, green: 0.88, blue: 0.82))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                isAnswered ? (option.isCorrect ? Color(red: 0.3, green: 0.7, blue: 0.4) : (isSelected ? Color(red: 0.8, green: 0.3, blue: 0.3) : Color.clear)) : (isSelected ? Color(red: 0.5, green: 0.45, blue: 0.4) : Color.clear),
                                lineWidth: 2
                            )
                    )
            )
        }
        .disabled(isAnswered)
    }
}

#Preview {
    QuizView(city: City.allCities[0])
}
