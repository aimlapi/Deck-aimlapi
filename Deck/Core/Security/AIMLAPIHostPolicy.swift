// Copyright © 2024–2026 Yuze Pan. Licensed under the Deck License; see LICENSE.md.

import Foundation

/// Where an AI/ML API key may be sent: the API host itself, over HTTPS.
nonisolated enum AIMLAPIHostPolicy {
    static let apiHost = "api.aimlapi.com"

    static func mayCarryKey(_ url: URL?) -> Bool {
        guard let url,
              url.scheme?.lowercased() == "https",
              url.user == nil, url.password == nil,
              url.port == nil || url.port == 443 else { return false }
        return url.host?.lowercased() == apiHost
    }
}
