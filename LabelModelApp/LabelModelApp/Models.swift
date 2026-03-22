import SwiftUI

struct City: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CGPoint
    let questions: [Question]
}

struct Question: Identifiable {
    let id = UUID()
    let title: String
    let imageName: String
    let description: String
    let options: [Option]
}

struct Option: Identifiable {
    let id = UUID()
    let text: String
    let isCorrect: Bool
}
