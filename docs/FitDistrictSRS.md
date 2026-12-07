
# Software Requirements Specification

**Project Name:** Fit District  
**Team:** Cameron Wilkerson and RJ Hester  
**Course:** CSC 340  
**Version:** 2.0 — Final Iteration  
**Date:** 2026-12-07  

---

## 1. Overview

### Vision

Fit District is an online clothing marketplace designed to help customers discover clothing from multiple retail providers in one application.

The platform allows customers to discover products, compare clothing offerings, subscribe to retailers, make simulated purchases, and share product reviews.

### Glossary

- **Customer:** A shopper who interacts with clothing providers and purchases products.
- **Provider:** A retailer or seller offering clothing through Fit District.
- **Product:** A clothing item offered by a provider.
- **Subscription:** A relationship allowing a customer to follow a clothing provider.
- **Review:** A rating and comment submitted by a customer about a product.
- **Purchase Order:** A persistent record of a simulated customer purchase.
- **System Administrator:** A user responsible for platform management and content moderation.
- **Moderation:** The process of approving, rejecting, or removing platform content.

### Primary Users and Roles

- **Customer:** Manages profiles, browses products, subscribes to providers, purchases clothing, and writes reviews.
- **Provider:** Manages business profiles, products, customer activity, and review responses.
- **System Administrator:** Manages customer accounts, moderates products and reviews, and monitors platform statistics.

### Project Scope

- Customer and provider profile management.
- Clothing product creation and management.
- Customer product browsing.
- Provider subscriptions.
- Simulated clothing purchases.
- Purchase history and inventory updates.
- Customer reviews and provider responses.
- Administrator account management.
- Product and review moderation.
- Platform statistics.
- Persistent PostgreSQL database integration.
- Role-based authentication and authorization.

### Out of Scope

- Real credit card and financial payment processing.
- Shipping, returns, and refunds.
- Integration with external retail payment systems.
- Large-scale web scraping.
- AI clothing recommendations.
- Virtual clothing try-on.
- Native mobile applications.

---

## 2. Functional Requirements

### 2.1 Customer Stories — Cameron Wilkerson

#### US-1 — Manage Customer Profile

**Story:** As a customer, I want to create and modify my profile so that I can maintain accurate account information.

**Acceptance Criteria:**

- Customers can enter valid registration information.
- Customer profiles are saved in PostgreSQL.
- Existing customer information can be retrieved.
- Profile changes persist after refreshing the application.

#### US-2 — View Available Clothing Offerings

**Story:** As a customer, I want to browse clothing products so that I can discover available items from retail providers.

**Acceptance Criteria:**

- The application retrieves products from PostgreSQL.
- Approved products are displayed to customers.
- Product names, descriptions, prices, sizes, and inventory are displayed when available.
- Pending and rejected products are excluded from the customer product listing.

#### US-3 — Subscribe to Providers

**Story:** As a customer, I want to subscribe to clothing providers so that I can follow retailers that interest me.

**Acceptance Criteria:**

- Customers can view available providers.
- Customers can create provider subscriptions.
- Existing subscriptions appear under My Subscriptions.
- Duplicate subscriptions are prevented.
- Customers can unsubscribe from providers.
- Subscription changes persist in PostgreSQL.

#### US-4 — Write Reviews

**Story:** As a customer, I want to submit product reviews so that I can share feedback about clothing products.

**Acceptance Criteria:**

- Customers can select an approved product.
- Customers can submit a rating and review comment.
- Reviews are saved in PostgreSQL.
- New reviews receive a pending moderation status.
- Customers can retrieve their submitted reviews.
- Administrator moderation status is displayed.

#### US-5 — Purchase Clothing and View Purchase History

**Story:** As a customer, I want to purchase clothing and view previous orders so that I can keep track of my purchases.

**Acceptance Criteria:**

- Customers can select a product and quantity.
- The system validates product availability and quantity.
- The total purchase price is calculated using the stored product price.
- A purchase order is saved in PostgreSQL.
- Available product inventory decreases by the purchased quantity.
- Customers receive a purchase confirmation.
- Customers can view their purchase history.
- Orders exceeding available inventory are rejected.
- Inventory updates and order creation occur within a database transaction.

**Implementation Note:** Checkout is simulated and does not perform real financial transactions.

---

### 2.2 Provider Stories — RJ Hester

#### US-20 — Manage Provider Profile

**Story:** As a provider, I want to create, modify, or remove my business profile so that my information remains accurate.

**Acceptance Criteria:**

- Providers can register business profiles.
- Providers can retrieve and modify business information.
- Authorized profile changes persist in PostgreSQL.
- Profile removal follows the application's supported authorization and deletion rules.

#### US-21 — Create Products

**Story:** As a provider, I want to create clothing products so that customers can discover my merchandise.

**Acceptance Criteria:**

- Providers can enter product information.
- Products are associated with the correct provider.
- Product information is saved in PostgreSQL.
- Products are available for administrator moderation.

#### US-22 — Manage Products

**Story:** As a provider, I want to update or remove products so that customers receive accurate product information.

**Acceptance Criteria:**

- Providers can view their existing products.
- Providers can update product descriptions, prices, and inventory.
- Authorized providers can remove their products.
- Product changes persist in PostgreSQL.

#### US-23 — View Customer Activity

**Story:** As a provider, I want to view customer activity so that I can understand engagement with my business.

**Acceptance Criteria:**

- Providers can access their dashboard.
- Available customer activity statistics are retrieved from PostgreSQL.
- Statistics reflect supported customer interactions associated with the provider.

#### US-24 — Reply to Reviews

**Story:** As a provider, I want to respond to customer reviews so that I can address customer feedback.

**Acceptance Criteria:**

- Providers can view reviews associated with their products.
- Providers can submit review responses.
- Responses are saved in PostgreSQL.
- Responses remain associated with the corresponding reviews.

---

### 2.3 System Administrator Stories — RJ Hester

#### US-30 — Manage User Access

**Story:** As a system administrator, I want to manage customer accounts so that I can enforce platform rules.

**Acceptance Criteria:**

- Administrators can view customer accounts.
- Administrators can modify supported account statuses.
- Account status changes persist in PostgreSQL.
- Restricted accounts should be prevented from performing prohibited operations.

#### US-31 — Moderate Products

**Story:** As a system administrator, I want to moderate product listings so that available products follow platform guidelines.

**Acceptance Criteria:**

- Administrators can view submitted products.
- Administrators can approve or reject product listings.
- Moderation decisions persist in PostgreSQL.
- Only approved products appear on the customer product browsing page.

#### US-32 — Moderate Reviews

**Story:** As a system administrator, I want to moderate customer reviews so that inappropriate content can be handled.

**Acceptance Criteria:**

- Administrators can view customer reviews.
- Administrators can update supported review moderation statuses.
- Administrators can remove inappropriate reviews.
- Review moderation decisions persist in PostgreSQL.
- Customers can retrieve the updated moderation status of their reviews.

#### US-33 — View Usage Statistics

**Story:** As a system administrator, I want to view platform statistics so that I can monitor application activity.

**Acceptance Criteria:**

- Administrators can access the statistics dashboard.
- Available customer, provider, product, subscription, and review metrics are displayed.
- Statistics are calculated using corresponding database records.

---

## 3. Non-Functional Requirements

### Performance

- At least 95% of normal page requests should complete within three seconds.
- Product browsing and purchase operations should provide reasonable response times.
- Performance results must be recorded during testing.

### Reliability

- Customer profiles, provider profiles, products, subscriptions, purchases, and reviews must persist after application restarts.
- Invalid purchase requests must not create inconsistent inventory or order records.
- Database transactions should maintain consistent purchase operations.

### Security

- Authentication is managed using Spring Security.
- Credentials must not be committed to GitHub.
- Database and application credentials are configured through environment variables.
- Protected operations should require appropriate authorization.
- Customers and providers should not be permitted to modify records belonging to other users.
- Passwords must not be stored as plain text in the application database.

### Usability

- Application navigation should be consistent across user roles.
- Required fields should be clearly identified.
- Successful operations should display confirmation messages.
- Invalid operations should provide understandable error messages.
- At least 90% of test users should be able to browse clothing and locate a provider without assistance.

### Maintainability

- The application follows the Model-View-Controller architecture.
- Controllers, services, repositories, entities, and templates are organized into separate components.
- Development changes are tracked using GitHub commits, issues, milestones, and pull requests.

---

## 4. System Architecture and Constraints

### Technology Stack

- Java 21
- Spring Boot
- Spring MVC
- Spring Security
- Spring Data JPA
- Hibernate
- FreeMarker
- HTML, CSS, and JavaScript
- Neon PostgreSQL
- Maven
- Docker
- Render
- GitHub

### Architecture

Browser → Controller → Service → Repository → PostgreSQL

FreeMarker templates generate the customer, provider, and administrator interfaces using information supplied by MVC controllers.

### System Policies

- Only approved products are displayed in customer product browsing.
- Purchase quantities must be positive and must not exceed available inventory.
- Product prices are retrieved from the database when calculating purchase totals.
- Customer reviews are submitted for administrator moderation.
- Providers should only manage their own products and profiles.
- Administrator functionality should require administrator authorization.

### Known Implementation Limitations

- Checkout is simulated rather than connected to a real payment processor.
- The current customer demonstration account uses a fixed customer ID.
- Individual customer authentication and record ownership enforcement require further improvement.
- Review eligibility is not currently restricted to customers who previously purchased or subscribed to the associated offering.
- Final security, performance, provider, and administrator testing remains necessary.

---

## 5. Course Milestones

- **M1 Requirements:** Define requirements, actors, and user stories.
- **M2 High-Fidelity Prototype:** Develop customer and provider interfaces.
- **M3 Design:** Establish architecture, entities, and database relationships.
- **M4 Backend API:** Implement persistent backend functionality.
- **M5 Increment:** Connect application interfaces to backend operations.
- **M6 Final Iteration:** Integrate application functionality, complete testing, update documentation, and prepare the final demonstration.

---

## 6. Requirements Testing

The functional and non-functional requirements are evaluated using the final requirements testing plan.

See [TestingPlan.md](TestingPlan.md) for test scenarios, expected outcomes, observed results, and remaining tests.

The presence of an implementation does not establish that every acceptance criterion has passed testing.

## 7. Change Management

Requirements changes are documented through GitHub issues, commits, milestones, and pull requests.

The SRS, UML class diagram, testing plan, and README files should be updated whenever significant implementation changes occur.

## 8. Supporting Documentation

- [UML Class Diagram](FitDistrict-UML.md)
- [Requirements Testing Plan](TestingPlan.md)
- [Main Project README](../README.md)
- [Backend Documentation](../backend-api/README.md)
