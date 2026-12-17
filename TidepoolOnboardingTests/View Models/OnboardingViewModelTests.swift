//
//  OnboardingViewModelTests.swift
//  TidepoolOnboardingTests
//
//  Created by Darin Krauss on 3/12/21.
//  Copyright © 2021 Tidepool Project. All rights reserved.
//

import XCTest
import UIKit
import TidepoolKit
import LoopKit
import LoopKitUI
@testable import TidepoolOnboarding

@MainActor
class OnboardingViewModelTests: XCTestCase {
    var onboarding: TidepoolOnboarding!
    var onboardingViewModel: OnboardingViewModel!

    override func setUp() {
        onboarding = TidepoolOnboarding()
        onboarding.sectionProgression.startSection(.welcome)
        onboarding.deviceValid = true
        onboarding.appValid = true
        onboarding.attestationKeyID = "testKeyID"
        onboarding.prescription = .test
        onboarding.prescriberProfile = .test
        onboarding.therapySettings = .test
        onboarding.notificationAuthorization = .notDetermined
        onboarding.criticalAlertAllowed = false
        onboarding.notificationAllowed = false
        onboarding.timeSensitiveNotificationAllowed = false
        onboarding.healthStoreAuthorization = .notDetermined
        onboarding.cgmManagerIdentifier = "CGM Manager Identifier"
        onboarding.pumpManagerIdentifier = "Pump Manager Identifier"
        onboarding.dosingEnabled = false
        onboardingViewModel = OnboardingViewModel(onboarding: onboarding, onboardingProvider: MockOnboardingProvider())
    }

    func testlastAccessDateInitialization() {
        XCTAssertEqual(onboardingViewModel.lastAccessDate, onboarding.lastAccessDate)
    }

    func testlastAccessDateForwarding() {
        onboardingViewModel.lastAccessDate = Date()
        XCTAssertEqual(onboarding.lastAccessDate, onboardingViewModel.lastAccessDate)
    }

    func testSectionProgressionInitialization() {
        XCTAssertEqual(onboardingViewModel.sectionProgression, onboarding.sectionProgression)
    }

    func testSectionProgressionForwarding() {
        onboardingViewModel.sectionProgression.completeSection(.welcome)
        XCTAssertEqual(onboarding.sectionProgression, onboardingViewModel.sectionProgression)
    }

    func testDeviceValidInitialization() {
        XCTAssertEqual(onboardingViewModel.deviceValid, onboarding.deviceValid)
    }

    func testDeviceValidForwarding() {
        onboardingViewModel.deviceValid = false
        XCTAssertEqual(onboarding.deviceValid, onboardingViewModel.deviceValid)
    }

    func testAppValidInitialization() {
        XCTAssertEqual(onboardingViewModel.appValid, onboarding.appValid)
    }

    func testAppValidForwarding() {
        onboardingViewModel.appValid = false
        XCTAssertEqual(onboarding.appValid, onboardingViewModel.appValid)
    }

    func testAttestationKeyIDInitialization() {
        XCTAssertEqual(onboardingViewModel.attestationKeyID, onboarding.attestationKeyID)
    }

    func testAttestationKeyIDForwarding() {
        onboardingViewModel.attestationKeyID = nil
        XCTAssertEqual(onboarding.attestationKeyID, onboardingViewModel.attestationKeyID)
    }

    func testPrescriptionInitialization() {
        XCTAssertEqual(onboardingViewModel.prescription, onboarding.prescription)
    }

    func testPrescriptionForwarding() {
        onboardingViewModel.prescription = TPrescription(id: "abcdef")
        XCTAssertEqual(onboarding.prescription, onboardingViewModel.prescription)
    }

    func testPrescriptionSetsTherapySettings() {
        onboarding.therapySettings = nil
        onboardingViewModel.prescription = .mock()
        XCTAssertNotNil(onboarding.therapySettings)
    }

    func testPrescriptionSetsCGMManagerIdentifier() {
        onboarding.cgmManagerIdentifier = nil
        onboardingViewModel.prescription = .mock()
        XCTAssertNotNil(onboarding.cgmManagerIdentifier)
    }

    func testPrescriptionSetsPumpManagerIdentifier() {
        onboarding.pumpManagerIdentifier = nil
        onboardingViewModel.prescription = .mock()
        XCTAssertNotNil(onboarding.pumpManagerIdentifier)
    }

    func testPrescriberProfileInitialization() {
        XCTAssertEqual(onboardingViewModel.prescriberProfile, onboarding.prescriberProfile)
    }

    func testPrescriberProfileForwarding() {
        onboardingViewModel.prescriberProfile = TProfile(fullName: "Forwarding Test")
        XCTAssertEqual(onboarding.prescriberProfile, onboardingViewModel.prescriberProfile)
    }

    func testTherapySettingsInitialization() {
        XCTAssertEqual(onboardingViewModel.therapySettings, onboarding.therapySettings)
    }

    func testTherapySettingsForwarding() {
        onboardingViewModel.therapySettings = TherapySettings(defaultRapidActingModel: .fiasp)
        XCTAssertEqual(onboarding.therapySettings, onboardingViewModel.therapySettings)
    }

    func testNotificationAuthorizationInitialization() {
        XCTAssertEqual(onboardingViewModel.notificationAuthorization, onboarding.notificationAuthorization)
    }

    func testNotificationAuthorizationForwarding() {
        onboardingViewModel.notificationAuthorization = .authorized
        XCTAssertEqual(onboarding.notificationAuthorization, onboardingViewModel.notificationAuthorization)
    }

    func testCriticalAlertAllowedInitialization() {
        XCTAssertEqual(onboardingViewModel.criticalAlertAllowed, onboarding.criticalAlertAllowed)
    }

    func testCriticalAlertAllowedForwarding() {
        onboardingViewModel.criticalAlertAllowed = true
        XCTAssertEqual(onboarding.criticalAlertAllowed, onboardingViewModel.criticalAlertAllowed)
    }

    func testNotificationAllowedInitialization() {
        XCTAssertEqual(onboardingViewModel.notificationAllowed, onboarding.notificationAllowed)
    }

    func testNotificationAllowedForwarding() {
        onboardingViewModel.notificationAllowed = true
        XCTAssertEqual(onboarding.notificationAllowed, onboardingViewModel.notificationAllowed)
    }

    func testTimeSensitiveNotificationAllowedInitialization() {
        XCTAssertEqual(onboardingViewModel.timeSensitiveNotificationAllowed, onboarding.timeSensitiveNotificationAllowed)
    }

    func testTimeSensitiveNotificationAllowedForwarding() {
        onboardingViewModel.timeSensitiveNotificationAllowed = true
        XCTAssertEqual(onboarding.timeSensitiveNotificationAllowed, onboardingViewModel.timeSensitiveNotificationAllowed)
    }

    func testHealthStoreAuthorizationInitialization() {
        XCTAssertEqual(onboardingViewModel.healthStoreAuthorization, onboarding.healthStoreAuthorization)
    }

    func testHealthStoreAuthorizationForwarding() {
        onboardingViewModel.healthStoreAuthorization = .determined
        XCTAssertEqual(onboarding.healthStoreAuthorization, onboardingViewModel.healthStoreAuthorization)
    }

    func testCGMManagerIdentifierInitialization() {
        XCTAssertEqual(onboardingViewModel.cgmManagerIdentifier, onboarding.cgmManagerIdentifier)
    }

    func testCGMManagerIdentifierForwarding() {
        onboardingViewModel.cgmManagerIdentifier = "New CGM Manager Identifier"
        XCTAssertEqual(onboarding.cgmManagerIdentifier, onboardingViewModel.cgmManagerIdentifier)
    }

    func testPumpManagerIdentifierInitialization() {
        XCTAssertEqual(onboardingViewModel.pumpManagerIdentifier, onboarding.pumpManagerIdentifier)
    }

    func testPumpManagerIdentifierForwarding() {
        onboardingViewModel.pumpManagerIdentifier = "New Pump Manager Identifier"
        XCTAssertEqual(onboarding.pumpManagerIdentifier, onboardingViewModel.pumpManagerIdentifier)
    }

    func testDosingEnabledInitialization() {
        XCTAssertEqual(onboardingViewModel.dosingEnabled, onboarding.dosingEnabled)
    }

    func testDosingEnabledForwarding() {
        onboardingViewModel.dosingEnabled = true
        XCTAssertEqual(onboarding.dosingEnabled, onboardingViewModel.dosingEnabled)
    }

    func testIsCGMManagerOnboardedInitializationIfNoActiveCGMManager() {
        XCTAssertFalse(onboardingViewModel.isCGMManagerOnboarded)
    }

    func testIsPumpManagerOnboardedInitializationIfNoActivePumpManager() {
        XCTAssertFalse(onboardingViewModel.isPumpManagerOnboarded)
    }

    func testUpdateLastAccessedDateUpdatesDate() {
        let lastAccessDate = onboardingViewModel.lastAccessDate
        onboardingViewModel.updateLastAccessedDate()
        XCTAssertNotEqual(onboardingViewModel.lastAccessDate, lastAccessDate)
    }

    func testUpdateLastAccessDateRestartsWithoutPrescriptionAndPastDate() {
        onboardingViewModel.prescription = nil
        onboardingViewModel.lastAccessDate = Date().addingTimeInterval(.days(-7)).addingTimeInterval(.seconds(-5))
        XCTAssertTrue(onboardingViewModel.sectionProgression.isStarted)
        onboardingViewModel.updateLastAccessedDate()
        XCTAssertFalse(onboardingViewModel.sectionProgression.isStarted)
    }

    func testUpdateLastAccessDateDoesNotRestartsWithPrescriptionAndPastDate() {
        onboardingViewModel.lastAccessDate = Date().addingTimeInterval(.days(-7)).addingTimeInterval(.seconds(-5))
        XCTAssertTrue(onboardingViewModel.sectionProgression.isStarted)
        onboardingViewModel.updateLastAccessedDate()
        XCTAssertTrue(onboardingViewModel.sectionProgression.isStarted)
    }

    func testUpdateLastAccessDateDoesNotRestartsWithoutPrescriptionAndNotPastDate() {
        onboardingViewModel.prescription = nil
        onboardingViewModel.lastAccessDate = Date().addingTimeInterval(.days(-7)).addingTimeInterval(.seconds(5))
        XCTAssertTrue(onboardingViewModel.sectionProgression.isStarted)
        onboardingViewModel.updateLastAccessedDate()
        XCTAssertTrue(onboardingViewModel.sectionProgression.isStarted)
    }

    // The setup view controller arrives as a `CompletionNotifying` existential; the completion must run
    // for pump and CGM setup regardless of how the Swift runtime handles the composed casts.
    func testPumpManagerViewControllerCompletionRunsDeviceCompletion() {
        var completed = false
        onboardingViewModel.deviceManagerOnboardingCompletion = { _ in completed = true }
        let setupViewController: CompletionNotifying = MockPumpManagerSetupViewController()
        onboardingViewModel.completionNotifyingDidComplete(setupViewController)
        XCTAssertTrue(completed)
        XCTAssertNil(onboardingViewModel.deviceManagerOnboardingCompletion)
    }

    func testCGMManagerViewControllerCompletionRunsDeviceCompletion() {
        var completed = false
        onboardingViewModel.deviceManagerOnboardingCompletion = { _ in completed = true }
        let setupViewController: CompletionNotifying = MockCGMManagerSetupViewController()
        onboardingViewModel.completionNotifyingDidComplete(setupViewController)
        XCTAssertTrue(completed)
        XCTAssertNil(onboardingViewModel.deviceManagerOnboardingCompletion)
    }

    func testUnrelatedCompletionDoesNotRunDeviceCompletion() {
        var completed = false
        onboardingViewModel.deviceManagerOnboardingCompletion = { _ in completed = true }
        onboardingViewModel.completionNotifyingDidComplete(MockCompletionNotifying())
        XCTAssertFalse(completed)
        XCTAssertNotNil(onboardingViewModel.deviceManagerOnboardingCompletion)
    }
}

fileprivate class MockPumpManagerSetupViewController: UIViewController, PumpManagerOnboarding, CompletionNotifying {
    weak var pumpManagerOnboardingDelegate: PumpManagerOnboardingDelegate?
    weak var completionDelegate: CompletionDelegate?
}

fileprivate class MockCGMManagerSetupViewController: UIViewController, CGMManagerOnboarding, CompletionNotifying {
    weak var cgmManagerOnboardingDelegate: CGMManagerOnboardingDelegate?
    weak var completionDelegate: CompletionDelegate?
}

fileprivate class MockCompletionNotifying: CompletionNotifying {
    weak var completionDelegate: CompletionDelegate?
}

fileprivate extension TherapySettings {
    static var test: Self { .mockTherapySettings }
}

fileprivate extension TPrescription {
    static var test: Self { .mock() }
}

fileprivate extension TProfile {
    static var test: Self { TProfile(fullName: "Test") }
}
