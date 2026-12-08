import Foundation
import Testing

/// The AI/ML API key goes to the API host over HTTPS and nowhere else, redirects included.
@Suite("AI/ML API host policy")
struct AIMLAPIHostPolicyTests {
    @Test("The API host carries the key", arguments: [
        "https://api.aimlapi.com/v1/chat/completions",
        "https://API.AIMLAPI.COM/v1/models",
        "https://api.aimlapi.com:443/v1/chat/completions"
    ])
    func apiHost(url: String) {
        #expect(AIMLAPIHostPolicy.mayCarryKey(URL(string: url)))
    }

    @Test("Other hosts, schemes and ports do not", arguments: [
        "http://api.aimlapi.com/v1/chat/completions",
        "https://aimlapi.com/v1/chat/completions",
        "https://tools.aimlapi.com/v1/chat/completions",
        "https://api.aimlapi.com.example.com/v1/chat/completions",
        "https://evil-api.aimlapi.com/v1/chat/completions",
        "https://example.com/api.aimlapi.com/v1",
        "https://api.aimlapi.com:8443/v1/chat/completions",
        "https://user:pass@api.aimlapi.com/v1/chat/completions",
        "https://openrouter.ai/api/v1/chat/completions"
    ])
    func otherHosts(url: String) {
        #expect(!AIMLAPIHostPolicy.mayCarryKey(URL(string: url)))
    }

    @Test("A missing URL does not")
    func missingURL() {
        #expect(!AIMLAPIHostPolicy.mayCarryKey(nil))
    }
}
