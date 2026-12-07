# =============================================================================
# HI Service - Patient Registration Core (UC010)
# Conformance Test Specification
#
# Owner: Australian Digital Health Agency
# Version: 1.0
# Last Updated: 16-05-2026
#
# Source references:
#   - HealthcareIdentifiersService_ConformanceTestSpecification_v5.0.1.xlsx
#   - HealthcareIdentifiersService_ConformanceProfile_v5.0.doc (Business Requirement 005820, 005817)
#   - IHI Inquiry Search via B2B Web Service [TECH.SIS.HI.06.pdf]
# =============================================================================

# =============================================================================
# FEATURE SET: FS-HI-UC010-01 - Register patient and store core IHI details
# =============================================================================

Feature: Register patient and store core IHI details

    The system SHALL correctly create and maintain a patient record
    in accordance with HI Service requirements for UC.010


    Background:
        Given a healthcare software system connected to the HI Service


    # -----------------------------------------------------------------------------
    # TC-HI_010_005820-01: Store IHI details on initial assignment
    # Requirement: 005820 [HI Service Conformance Profile]
    # -----------------------------------------------------------------------------

    Scenario: Assign IHI during patient registration and store required details

        Given a new patient record is created
        And a matching Active, Verified patient record exists in the HI Service
        When an IHI is assigned to the patient record
        Then the system SHALL store the IHI number
        And the system SHALL store the IHI number status
        And the system SHALL store the IHI record status
        And the system SHALL store the date and time of assignment
        And the assignment time SHALL be stored to at least hours and minutes precision


    # -----------------------------------------------------------------------------
    # TC-HI_010_005820-02: Ensure completeness and persistence
    # Requirement: 005820 [HI Service Conformance Profile]
    # -----------------------------------------------------------------------------

    Scenario: Maintain complete and persistent IHI record

        Given an IHI has been assigned in a patient record
        When the stored IHI details are reviewed
        Then all of the following SHALL be present:
            | Data Element            |
            | IHI number              |
            | IHI number status       |
            | IHI record status       |
            | date and time of update |
        And the stored values SHALL persist for ongoing record maintenance


    # -----------------------------------------------------------------------------
    # TC-HI_010_005817-01: Patient record can be created without IHI
    # Requirement: 005817 [HI Service Conformance Profile]
    # -----------------------------------------------------------------------------

    Scenario: Create and save patient record without an assigned IHI

        Given a new patient record is being created
        And no IHI has been retrieved or assigned
        When the patient record is saved
        Then the system SHALL successfully create and store the patient record
        And the absence of an IHI SHALL NOT prevent record creation
