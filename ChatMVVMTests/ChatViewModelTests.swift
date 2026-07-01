import XCTest
@testable import ChatMVVM

@MainActor
final class ChatViewModelTests: XCTestCase {
    func testSendMessageAddsUserAndBotMessage() {
        let viewModel = ChatViewModel()

        viewModel.sendMessage("Hello")

        XCTAssertEqual(viewModel.messages.count, 2)
        XCTAssertEqual(viewModel.messages[0].text, "Hello")
        XCTAssertTrue(viewModel.messages[0].isUser)
        XCTAssertEqual(viewModel.messages[1].text, "Hi there! How can I help you today?")
        XCTAssertFalse(viewModel.messages[1].isUser)
    }

    func testSendMessageIgnoresEmptyInput() {
        let viewModel = ChatViewModel()

        viewModel.sendMessage("   ")

        XCTAssertTrue(viewModel.messages.isEmpty)
    }

    func testGenerateReplyForHelp() {
        let viewModel = ChatViewModel()

        let reply = viewModel.generateReply(for: "Can you help me?")

        XCTAssertEqual(reply, "Sure, tell me what you need help with.")
    }

    func testClearChatRemovesAllMessages() {
        let viewModel = ChatViewModel()
        viewModel.sendMessage("Test")

        viewModel.clearChat()

        XCTAssertTrue(viewModel.messages.isEmpty)
    }
}
