struct QuotaModelActivity: Codable, Equatable, Identifiable {
    var model: String
    var tokenDelta: Int

    var id: String { model }
}

struct QuotaHistoryPoint: Codable, Equatable, Identifiable {
    var timestamp: Int
    var claudeFiveHourRemaining: Double?
    var claudeWeekRemaining: Double?
    var claudeFableWeekRemaining: Double?
    var codexWeekRemaining: Double?
    var kimiFiveHourRemaining: Double?
    var kimiWeekRemaining: Double?
    var claudeActivity: [QuotaModelActivity] = []
    var codexActivity: [QuotaModelActivity] = []
    var kimiActivity: [QuotaModelActivity] = []
    /// Provider window IDs stay stable across display-language changes.
    var antigravityRemaining: [String: Double]?

    var id: Int { timestamp }

    enum CodingKeys: String, CodingKey {
        case timestamp
        case claudeFiveHourRemaining
        case claudeWeekRemaining
        case claudeFableWeekRemaining
        case codexWeekRemaining
        case kimiFiveHourRemaining
        case kimiWeekRemaining
        case claudeActivity
        case codexActivity
        case kimiActivity
        case antigravityRemaining
    }

    init(
        timestamp: Int,
        claudeFiveHourRemaining: Double? = nil,
        claudeWeekRemaining: Double? = nil,
        claudeFableWeekRemaining: Double? = nil,
        codexWeekRemaining: Double? = nil,
        kimiFiveHourRemaining: Double? = nil,
        kimiWeekRemaining: Double? = nil,
        claudeActivity: [QuotaModelActivity] = [],
        codexActivity: [QuotaModelActivity] = [],
        kimiActivity: [QuotaModelActivity] = [],
        antigravityRemaining: [String: Double]? = nil
    ) {
        self.timestamp = timestamp
        self.claudeFiveHourRemaining = claudeFiveHourRemaining
        self.claudeWeekRemaining = claudeWeekRemaining
        self.claudeFableWeekRemaining = claudeFableWeekRemaining
        self.codexWeekRemaining = codexWeekRemaining
        self.kimiFiveHourRemaining = kimiFiveHourRemaining
        self.kimiWeekRemaining = kimiWeekRemaining
        self.claudeActivity = claudeActivity
        self.codexActivity = codexActivity
        self.kimiActivity = kimiActivity
        self.antigravityRemaining = antigravityRemaining
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            timestamp: try container.decode(Int.self, forKey: .timestamp),
            claudeFiveHourRemaining: try container.decodeIfPresent(Double.self, forKey: .claudeFiveHourRemaining),
            claudeWeekRemaining: try container.decodeIfPresent(Double.self, forKey: .claudeWeekRemaining),
            claudeFableWeekRemaining: try container.decodeIfPresent(Double.self, forKey: .claudeFableWeekRemaining),
            codexWeekRemaining: try container.decodeIfPresent(Double.self, forKey: .codexWeekRemaining),
            kimiFiveHourRemaining: try container.decodeIfPresent(Double.self, forKey: .kimiFiveHourRemaining),
            kimiWeekRemaining: try container.decodeIfPresent(Double.self, forKey: .kimiWeekRemaining),
            claudeActivity: try container.decodeIfPresent([QuotaModelActivity].self, forKey: .claudeActivity) ?? [],
            codexActivity: try container.decodeIfPresent([QuotaModelActivity].self, forKey: .codexActivity) ?? [],
            kimiActivity: try container.decodeIfPresent([QuotaModelActivity].self, forKey: .kimiActivity) ?? [],
            antigravityRemaining: try container.decodeIfPresent([String: Double].self, forKey: .antigravityRemaining)
        )
    }
}

extension Array where Element == QuotaHistoryPoint {
    func firstAtOrAfter(_ timestamp: Int) -> Int {
        var low = 0
        var high = count
        while low < high {
            let mid = low + (high - low) / 2
            if self[mid].timestamp < timestamp {
                low = mid + 1
            } else {
                high = mid
            }
        }
        return low
    }
}
