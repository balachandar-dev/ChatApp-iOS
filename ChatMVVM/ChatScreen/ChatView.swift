import SwiftUI

struct ChatView: View {
    @StateObject private var viewModel = ChatViewModel()
    @State private var inputText = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                List(viewModel.messages) { message in
                    HStack {
                        if message.isUser {
                            Spacer()
                            Text(message.text)
                                .padding(10)
                                .background(Color.blue.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } else {
                            friendChatView(message: message)
                            Spacer()
                        }
                    }
                }

                HStack {
                    TextField("Type a message", text: $inputText)
                        .textFieldStyle(.roundedBorder)

                    Button("Send") {
                        viewModel.sendMessageSubject.send(inputText)
                        inputText = ""
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)
            }
            .navigationTitle("Simple Chat")
            .toolbar {
                Button("Clear") {
                    viewModel.clearChat()
                }
            }
        }
    }
}

struct friendChatView: View {
    let message: ChatMessage
    var body: some View {
    Text(message.text)
        .padding(10)
        .background(Color.blue.opacity(0.2))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
}

#Preview {
    ChatView()
}
