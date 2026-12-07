
# FIT DI$TRICT — Final Requirements Testing Plan

**Project Name:** Fit District — CSC 340 Team 6  
**Version:** 2.0  
**Date:** December 7, 2026  
**Team Members:** Cameron Wilkerson and RJ Hester

**Purpose:** Verify the functionality of Fit District across customer, provider, and system administrator roles. This testing plan evaluates functional requirements, database persistence, security, performance, and usability.

## Actors

- Customer C1: A shopper who browses clothing, manages a profile, subscribes to providers, purchases products, and submits reviews.
- Provider P1: A clothing retailer who manages a business profile, products, customer activity, and reviews.
- Provider P2: A separate retailer used for authorization testing.
- Product S1: A clothing item offered by a provider.
- System Administrator A1: An administrator responsible for account management, product moderation, review moderation, and platform statistics.

## Test Environment

- Java 21-compatible Spring Boot application
- Spring MVC and FreeMarker
- Spring Security
- Neon PostgreSQL database
- Local application: http://localhost:8080
- GitHub repository: https://github.com/mck5ly24/f26-team6

Use authorized demonstration accounts and disposable test records. Record actual results after executing each scenario.

## Use Cases

### 1. Customer — Create and Modify Customer Profile

1. C1 opens the customer registration page.
2. C1 enters valid profile information.
3. C1 submits the registration form.
4. C1 opens the customer profile page.
5. C1 updates their personal information and shopping preferences.
6. C1 saves the changes and refreshes the page.

**Expected Outcome:** Customer information is stored in PostgreSQL and updated information remains available after refreshing.

### 2. Customer — View Available Products

1. C1 logs into Fit District.
2. C1 selects Products from the navigation menu.
3. C1 views available clothing products.
4. C1 examines product names, descriptions, prices, sizes, and inventory.
5. Verify that products awaiting approval or rejected by the administrator are not displayed.

**Expected Outcome:** Approved products are retrieved from PostgreSQL and displayed with accurate product information.

### 3. Customer — Subscribe to Providers

1. C1 navigates to the Subscriptions page.
2. C1 selects an available clothing provider.
3. C1 clicks Subscribe.
4. C1 verifies that the provider appears under My Subscriptions.
5. C1 refreshes the page.
6. C1 attempts to subscribe to the same provider again.
7. C1 unsubscribes from the provider.

**Expected Outcome:** Subscriptions are saved in PostgreSQL, duplicate subscriptions are prevented, and unsubscribe operations are reflected in the database.

### 4. Customer — Purchase Clothing

1. C1 navigates to Products.
2. C1 selects the FIT DI$TRICT Black Hoodie.
3. C1 enters a quantity of one.
4. C1 clicks Purchase.
5. C1 receives a purchase confirmation.
6. C1 opens Purchase History.
7. C1 verifies the product name, quantity, total price, and order status.
8. C1 returns to Products and verifies that inventory decreased by one.
9. Attempt to purchase more units than are available.

**Expected Outcome:** A purchase order is stored in PostgreSQL, the correct total is calculated, inventory decreases, and invalid quantities are rejected.

**Implementation Note:** The purchase workflow simulates checkout. No real payment processing is performed.

### 5. Customer — Write Reviews

1. C1 navigates to Reviews.
2. C1 selects an available product.
3. C1 selects a rating between one and five.
4. C1 enters a review comment.
5. C1 submits the review.
6. C1 refreshes the page and verifies the saved review.
7. A1 reviews the submitted review through the administrator portal.

**Expected Outcome:** The review is saved in PostgreSQL with a pending moderation status. The administrator can review its content and update its moderation status.

### 6. Provider — Create, Modify, and Remove Provider Profile

1. P1 opens the provider registration page.
2. P1 enters valid business and contact information.
3. P1 submits the provider profile.
4. P1 opens the provider profile page.
5. P1 updates the business description or contact information.
6. P1 saves the changes.
7. Test profile removal using a disposable provider account.

**Expected Outcome:** Provider information is created and updated in PostgreSQL. Authorized profile removal follows the application's supported deletion rules.

### 7. Provider — Create Products

1. P1 logs into the provider portal.
2. P1 opens the product management page.
3. P1 enters a clothing product name, description, price, size, and inventory.
4. P1 submits the product.
5. P1 verifies the new product appears in the product list.
6. A1 reviews the submitted product.

**Expected Outcome:** The product is saved under the correct provider and becomes available for administrator moderation.

### 8. Provider — Manage Products

1. P1 opens the product management page.
2. P1 selects an existing product.
3. P1 changes its price, description, or inventory.
4. P1 saves the changes and refreshes the page.
5. P1 removes a disposable product.

**Expected Outcome:** Updated product information persists in PostgreSQL. Removed products are no longer available through the applicable product listing.

### 9. Provider — View Customer Activity

1. P1 opens the provider dashboard.
2. P1 examines the available customer activity statistics.
3. C1 performs a supported customer interaction, such as subscribing or submitting a review.
4. P1 refreshes the dashboard.

**Expected Outcome:** The dashboard retrieves available customer activity information associated with P1 and reflects relevant database changes.

### 10. Provider — Reply to Reviews

1. P1 opens the provider reviews page.
2. P1 selects a customer review associated with their products.
3. P1 enters and submits a response.
4. P1 refreshes the reviews page.

**Expected Outcome:** The provider response is saved in PostgreSQL and remains associated with the correct customer review.

### 11. System Administrator — Manage User Access

1. A1 logs into the administrator portal.
2. A1 opens customer account management.
3. A1 selects a disposable customer account.
4. A1 changes the account status using the available management controls.
5. A1 refreshes the customer list.
6. Test whether a restricted account is prevented from performing protected operations.

**Expected Outcome:** Account status changes persist in PostgreSQL. Restricted accounts cannot perform operations prohibited by their account status.

### 12. System Administrator — Moderate Products

1. A1 opens the product moderation page.
2. A1 selects a product awaiting approval.
3. A1 approves the product.
4. C1 opens the customer products page and verifies its visibility.
5. A1 rejects a separate disposable product.
6. C1 refreshes the products page.

**Expected Outcome:** Approved products become available to customers. Rejected and pending products remain unavailable for customer purchases.

### 13. System Administrator — Moderate Reviews

1. A1 opens the administrator reviews page.
2. A1 locates a review submitted by C1.
3. A1 approves the review.
4. C1 refreshes the customer reviews page.
5. A1 removes an inappropriate disposable test review.

**Expected Outcome:** Review moderation changes persist in PostgreSQL and are reflected in the relevant review interfaces.

### 14. System Administrator — View Usage Statistics

1. A1 opens the administrator statistics dashboard.
2. A1 examines the available customer, provider, product, subscription, and review statistics.
3. Perform a supported test operation that changes a displayed metric.
4. A1 refreshes the dashboard.

**Expected Outcome:** Available platform statistics accurately reflect the corresponding database records.

## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)

### Performance Requirements

**Scenario P1: Product browsing response time**

- Setup: Running application with available clothing products.
- Steps:
  1. Open the customer products page.
  2. Measure page response time using browser developer tools.
  3. Repeat ten times after server warm-up.
- Expected Outcome: At least 95% of requests complete within 1.5 seconds.

**Scenario P2: Customer purchase response time**

- Setup: Active customer and approved product with sufficient inventory.
- Steps:
  1. Submit a valid test purchase.
  2. Measure the response time.
  3. Verify the saved order and updated inventory.
- Expected Outcome: Purchase completes within the proposed two-second target without duplicate orders or inconsistent inventory.

### Security and Privacy Requirements

**Scenario S1: Role-Based Access Control**

- Setup: Customer, provider, and administrator test accounts.
- Steps:
  1. Log in as a customer and attempt to access administrator pages.
  2. Log in as a provider and attempt administrative moderation.
  3. Attempt to access protected pages without authentication.
- Expected Outcome: Unauthorized requests are denied or redirected to login.

**Scenario S2: Account and Product Ownership**

- Setup: Separate authorized test customer and provider records.
- Steps:
  1. Attempt to access another customer's profile or purchase history.
  2. Attempt to modify a product belonging to another provider.
  3. Attempt to modify another customer's subscription or review.
- Expected Outcome: Unauthorized access and modifications are prevented.

**Known Limitation:** The current customer demonstration login uses a fixed customer ID. Individual customer authentication and ownership enforcement require further verification and improvement.

### Usability Requirements

**Scenario U1: Customer Navigation**

- Setup: Customer test account.
- Steps:
  1. Navigate to Products, Subscriptions, Purchase History, Reviews, and Profile.
  2. Complete a test purchase without developer assistance.
- Expected Outcome: Navigation is understandable, required actions are accessible, and confirmation messages are displayed.

**Scenario U2: Form Validation**

- Setup: Active customer and provider accounts.
- Steps:
  1. Submit a form with missing required information.
  2. Attempt to purchase an invalid quantity.
  3. Correct the invalid information and submit again.
- Expected Outcome: Invalid input is rejected with understandable feedback. Valid corrected submissions are accepted.

### Data Persistence Requirements

**Scenario D1: Database Persistence**

- Steps:
  1. Create or update an authorized test record.
  2. Refresh the corresponding page.
  3. Restart the application.
  4. Retrieve the record again.
  5. Verify the corresponding PostgreSQL record in Neon.
- Expected Outcome: Saved data remains available after refreshing and restarting the application.

## Test Execution Record


## Test Execution Record

**Testing Date:** December 7, 2026

| Test | Actual Outcome / Evidence | Status |
| --- | --- | --- |
| Customer login | Successfully authenticated and loaded customer profile | PASS |
| Customer registration | Created Final Demo Customer with ID 7 | PASS |
| Customer profile update | Updated customer name and restored original information | PASS |
| Browse products | Products, prices, descriptions, and inventory retrieved from Neon | PASS |
| Subscribe to provider | Subscription created successfully with ACTIVE status | PASS |
| Unsubscribe from provider | Subscription successfully removed | PASS |
| Purchase clothing | Order #1 created for $67.00 | PASS |
| Inventory update | Hoodie inventory decreased from 20 to 19 | PASS |
| Purchase history | Saved purchase displayed successfully | PASS |
| Write reviews | Five-star review submitted and retrieved | PASS |
| Review moderation | Administrator changed review status from PENDING to APPROVED | PASS |
| Administrator customer retrieval | Newly registered customer ID 7 displayed | PASS |
| Administrator statistics | Displayed 1 provider, 5 customers, 4 products, and 1 active subscription | PASS |
| Provider profile management | Awaiting team member confirmation | Pending |
| Provider product creation | Awaiting team member confirmation | Pending |
| Provider product management | Awaiting team member confirmation | Pending |
| Provider customer activity | Awaiting team member confirmation | Pending |
| Provider review replies | Awaiting team member confirmation | Pending |
| Administrator account suspension | Awaiting team member confirmation | Pending |
| Administrator product moderation | Awaiting team member confirmation | Pending |
| Performance testing | Formal response time measurements not recorded | Pending |
| Security and authorization | Fixed demonstration customer ID requires improvement | Partial |
| Database persistence | Customer records, subscriptions, purchases, and reviews successfully stored and retrieved | PASS for observed operations |
| Render deployment | Final merged commit 27b4c30 deployed successfully | PASS for deployment |

## Final Integration Results

- Customer, provider, and administrator code integrated into the main branch.
- Final pull request #34 successfully merged.
- Final Iteration milestone and related issues organized.
- Final application successfully deployed to Render.
- Required project documentation updated.

## Known Limitations

- Checkout is simulated and does not process real payments.
- Customer authentication currently uses a fixed demonstration customer ID.
- Individual customer ownership enforcement requires improvement before public use.
- Provider-side test results require confirmation from the responsible team member.

## Conclusion

All five primary customer use cases were implemented and demonstrated successfully during local functionality testing. Customer-to-administrator integration was verified through customer registration and review moderation.

Remaining security, performance, and provider-side tests should be completed and documented before declaring the entire system fully verified.


## Completion Criteria

All required use cases must be demonstrated using the final integrated application. Actual test results must be recorded, identified defects corrected, and failed scenarios retested before final submission.
