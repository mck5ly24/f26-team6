# FIT DI$TRICT Testing Plan

**Project Name:** FIT DI$TRICT — CSC 340 Team 6  
**Version:** 1.0  
**Date:** December 1, 2026  
**Purpose:** Verify that FIT DI$TRICT supports customer subscriptions, provider product management, and administrative product moderation. This plan also evaluates performance, security, privacy, usability, and data persistence.

## Actors
- Provider P: P1 manages a fitness business profile and its products; P2 is a separate provider used for authorization testing.
- Customer C: C1 browses fitness offerings, manages a profile, and manages subscriptions.
- Service S: A fitness product or service offered by a provider through FIT DI$TRICT.
- SysAdmin A: A1 reviews submitted products and approves or rejects them.

## Test Environment
- Spring Boot backend, FreeMarker web interface, Spring Security, and PostgreSQL (Neon).
- Local application or deployed Render instance: https://fit-district-api.onrender.com.
- Browser for UI testing and EchoAPI for REST endpoint testing.
- Use authorized test accounts and disposable test records. Reset test data between scenarios when necessary.
- Record actual outcomes and Pass/Fail after execution; all scenarios below are planned tests, not verified results.

## Use Cases

#### 1. Customer: US-CUST-001 — Register & manage profile
1. Customer C1 logs in for the first time and creates a profile.
2. C1 edits their profile to add preferences.
3. C1 exits and logs in again.
4. **Expected outcome:** The saved profile information and preferences persist and belong to C1.

#### 2. Customer: Browse fitness offerings
1. C1 opens the offerings page.
2. C1 selects an approved fitness product and views its details.
3. **Expected outcome:** Approved offerings display accurate product information; rejected or pending products are not available for customer subscription.

#### 3. Customer: Create a subscription
1. C1 selects an available fitness offering.
2. C1 completes the subscription workflow using valid test data.
3. **Expected outcome:** A subscription is saved and appears in C1's subscription list.

#### 4. Customer: Manage subscriptions
1. C1 opens their subscriptions page and selects an existing subscription.
2. C1 uses the supported cancellation or management action.
3. **Expected outcome:** The subscription reflects the requested change and remains consistent after refreshing the page.

#### 5. Provider: Manage business profile
1. P1 opens the provider profile and updates business name, contact name, email, phone, or description.
2. P1 saves the changes and refreshes the page.
3. **Expected outcome:** Valid changes persist in PostgreSQL; invalid input is rejected without corrupting existing data.

#### 6. Provider: Create a product
1. P1 opens the provider product management page and submits a new product with valid information.
2. Verify creation using `POST /api/providers/{providerId}/products` and retrieval using `GET /api/providers/{providerId}/products` when testing the API directly.
3. Submit a second request that omits a required field.
4. **Expected outcome:** The valid product is saved under P1 and is available for moderation. Invalid data is rejected without creating an incomplete product.

#### 7. Provider: Update and delete a product
1. P1 selects an existing product and edits its information.
2. Verify the updated data using `PUT /api/products/{id}` and `GET /api/products/{id}` when testing the API directly.
3. P1 deletes a disposable product using the supported UI action or `DELETE /api/products/{id}`.
4. **Expected outcome:** Updated information persists; the deleted product no longer appears in the provider's product list.

#### 8. SysAdmin: Approve a product
1. A1 identifies a product awaiting moderation.
2. A1 approves it using `POST /api/admin/products/{id}/approve` or the corresponding UI action if available.
3. **Expected outcome:** Product status becomes `APPROVED` and remains approved after retrieval; the product is eligible for customer discovery.

#### 9. SysAdmin: Reject a product
1. A1 identifies a separate product awaiting moderation.
2. A1 rejects it using `POST /api/admin/products/{id}/reject` or the corresponding UI action if available.
3. **Expected outcome:** Product status becomes `REJECTED` and the product is unavailable for new customer subscriptions.

## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)

### Performance Requirements

**Scenario P1: Discover page response time ≤ 1.5 seconds**
- **Setup:** Server under typical load with 5 active providers and at least 10 services.
- **Steps:**
  1. Measure the offerings page load time using browser developer tools.
  2. Repeat 10 times under comparable conditions after server warm-up.
- **Expected Outcome:** At least 95% of requests complete within 1.5 seconds. With 10 measurements, all 10 must meet the threshold.

**Scenario P2: Provider product management response time**
- **Setup:** Authenticated provider with at least 10 products on a warmed-up server.
- **Steps:**
  1. Measure the product list response time across 10 requests.
  2. Create and update disposable products across 10 requests for each operation; verify the saved records.
- **Expected Outcome:** As a proposed target, at least 95% of requests for each operation complete within 2 seconds without failed writes or duplicate records.

### Security & Privacy Requirements

**Scenario S1: Authentication and role-based access control**
- **Setup:** Separate Customer, Provider, and SysAdmin test accounts, plus an unauthenticated session.
- **Steps:**
  1. Attempt to access protected provider and admin operations without signing in.
  2. Sign in as C1 and attempt provider product creation and administrative approval.
  3. Sign in as P1 and attempt administrative approval or rejection.
  4. Sign in as A1 and perform a valid moderation operation.
- **Expected Outcome:** Unauthorized requests are denied or redirected to login as appropriate, with no unauthorized data changes. Authorized administrative operations succeed.

**Scenario S2: Data privacy and ownership protection**
- **Setup:** Two separate provider accounts and customer test records.
- **Steps:**
  1. Sign in as P1 and attempt to edit or delete a product owned by P2 by changing its ID in a direct API request.
  2. Attempt to access another customer's private profile or subscription using C1's session.
  3. Inspect returned data for passwords, database credentials, or other unnecessary private information.
- **Expected Outcome:** Unauthorized access and modifications are denied, private data is not disclosed, and existing records remain unchanged.

### Usability Requirements

**Scenario U1: Customer navigation and subscription workflow**
- **Setup:** Customer test account and at least one approved offering.
- **Steps:**
  1. Navigate from the customer dashboard to offerings, product details, and subscriptions without developer assistance.
  2. Complete a valid subscription workflow and return to the subscription list.
- **Expected Outcome:** Navigation labels are understandable, the workflow can be completed without assistance, and the result is clearly visible.

**Scenario U2: Provider product form and validation feedback**
- **Setup:** Authenticated provider account with access to the product management interface.
- **Steps:**
  1. Open the product creation form and omit a required field.
  2. Submit the form, review the validation feedback, correct the input, and submit again.
  3. Locate the newly created product and edit it.
- **Expected Outcome:** Required fields and error messages are understandable, the corrected submission succeeds, and the updated product appears in the provider dashboard.

## Test Execution Record

| Test | Actual outcome / evidence | Status |
| --- | --- | --- |
| Use cases 1–9 | Record each use case individually during execution | Not run |
| P1 | Record page load times | Not run |
| P2 | Record API response times | Not run |
| S1 | Record access-control results | Not run |
| S2 | Record ownership and privacy results | Not run |
| U1 | Record customer workflow results | Not run |
| U2 | Record provider form results | Not run |

**Completion criteria:** Execute all applicable scenarios, document failures and corrective actions, and retest failed scenarios. Confirm the customer workflows, moderation visibility rules, and performance targets against the team's approved requirements before final submission.
