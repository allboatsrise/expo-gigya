//
//  GigyaExtension.swift
//  AwesomeProject
//
//  Created by Shmuel, Sagi on 26/12/2019.
//  Copyright © 2019 Facebook. All rights reserved.
//

import Foundation
import gigya_react_native_plugin_for_sap_customer_data_cloud
import Gigya

@objc public class GigyaExtension: NSObject {
  @objc public func setMySchema() {
    GigyaSdk.setSchema(HostModel.self)
  }
}

struct HostModel: GigyaAccountProtocol {
    var UID: String?

    var profile: GigyaProfile?

    var preferences: GigyaPreferences?

    var UIDSignature: String?

    var apiVersion: Int?

    var created: String?

    var createdTimestamp: Double?

    var isActive: Bool?

    var isRegistered: Bool?

    var isVerified: Bool?

    var lastLogin: String?

    var lastLoginTimestamp: Double?

    var lastUpdated: String?

    var lastUpdatedTimestamp: Double?

    var loginProvider: String?

    var oldestDataUpdated: String?

    var oldestDataUpdatedTimestamp: Double?

    var registered: String?

    var registeredTimestamp: Double?

    var signatureTimestamp: String?

    var socialProviders: String?

    var verified: String?

    var verifiedTimestamp: Double?


}

struct GigyaPreferences: Codable {
    var values: [String: GigyaJSONValue]

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        values = try container.decode([String: GigyaJSONValue].self)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(values)
    }
}

enum GigyaJSONValue: Codable {
    case string(String)
    case number(Double)
    case bool(Bool)
    case object([String: GigyaJSONValue])
    case array([GigyaJSONValue])
    case null

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if container.decodeNil() {
            self = .null
        } else if let value = try? container.decode(Bool.self) {
            self = .bool(value)
        } else if let value = try? container.decode(Double.self) {
            self = .number(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode([GigyaJSONValue].self) {
            self = .array(value)
        } else {
            self = .object(try container.decode([String: GigyaJSONValue].self))
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let value):
            try container.encode(value)
        case .number(let value):
            try container.encode(value)
        case .bool(let value):
            try container.encode(value)
        case .object(let value):
            try container.encode(value)
        case .array(let value):
            try container.encode(value)
        case .null:
            try container.encodeNil()
        }
    }
}
