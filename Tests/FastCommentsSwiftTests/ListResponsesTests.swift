import XCTest
@testable import FastCommentsSwift

/// Real records often lack optional fields, so these check that they parse. Requires FASTCOMMENTS_API_KEY and
/// FASTCOMMENTS_TENANT_ID; skipped when they are not set.
final class ListResponsesTests: XCTestCase {

    private func setUpApi() throws -> (tenantId: String, config: FastCommentsSwiftAPIConfiguration) {
        let env = ProcessInfo.processInfo.environment
        guard let apiKey = env["FASTCOMMENTS_API_KEY"], !apiKey.isEmpty,
              let tenantId = env["FASTCOMMENTS_TENANT_ID"], !tenantId.isEmpty else {
            throw XCTSkip("FASTCOMMENTS_API_KEY and FASTCOMMENTS_TENANT_ID must be set")
        }
        return (tenantId, FastCommentsSwiftAPIConfiguration(customHeaders: ["x-api-key": apiKey]))
    }

    func testSSOUsers() async throws {
        let (tenantId, config) = try setUpApi()
        let users = try await DefaultAPI.getSSOUsers(tenantId: tenantId, apiConfiguration: config).users
        XCTAssertFalse(users.isEmpty)
        XCTAssertTrue(users.allSatisfy { !$0.id.isEmpty })
    }

    func testBadgeProgress() async throws {
        let (tenantId, config) = try setUpApi()
        let response = try await DefaultAPI.getUserBadgeProgressList(tenantId: tenantId, apiConfiguration: config)
        XCTAssertFalse(response.userBadgeProgresses.isEmpty)
        XCTAssertTrue(response.userBadgeProgresses.allSatisfy { !$0.id.isEmpty })
    }

    func testTenantUsersPackagesAndNotifications() async throws {
        let (tenantId, config) = try setUpApi()
        let users = try await DefaultAPI.getTenantUsers(tenantId: tenantId, apiConfiguration: config).tenantUsers
        let packages = try await DefaultAPI.getTenantPackages(tenantId: tenantId, apiConfiguration: config).tenantPackages
        let notifications = try await DefaultAPI.getNotifications(tenantId: tenantId, apiConfiguration: config).notifications
        XCTAssertTrue(users.allSatisfy { !$0.id.isEmpty })
        XCTAssertTrue(packages.allSatisfy { !$0.id.isEmpty })
        XCTAssertTrue(notifications.allSatisfy { !$0.id.isEmpty })
    }
}
