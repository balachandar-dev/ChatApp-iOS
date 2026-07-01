import Foundation
import Combine

@MainActor
final class ChatViewModel: ObservableObject {
    @Published private(set) var messages: [ChatMessage] = []

    let sendMessageSubject = PassthroughSubject<String, Never>()
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        bind()
    }
    
    private func bind() {
        sendMessageSubject.sink { [weak self] text in
            self?.sendMessage(text)
        }
        .store(in: &cancellables)
    }
    
    func sendMessage(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let userMessage = ChatMessage(text: trimmed, isUser: true, timestamp: Date())
        messages.append(userMessage)

        let botReply = generateReply(for: trimmed)
        let botMessage = ChatMessage(text: botReply, isUser: false, timestamp: Date())
        messages.append(botMessage)
    
    }

    func clearChat() {
        messages.removeAll()
    }

    func generateReply(for input: String) -> String {
        if input.lowercased().contains("hello") {
            return "Hi there! How can I help you today?"
        }
        if input.lowercased().contains("help") {
            return "Sure, tell me what you need help with."
        }
        return "You said: \(input)"
    }
}
