
# FIT DI$TRICT — UML Class Diagrams

**Team:** Cameron Wilkerson and RJ Hester  
**Course:** CSC 340  
**Version:** Final Iteration  
**Updated:** December 7, 2026

## 1. Domain Model

The following diagram represents the persistent entities and relationships used by the Fit District application.

```mermaid
classDiagram
    class Customer
    class Provider
    class Product
    class Subscription
    class Review
    class ProviderReply
    class ReviewReport

    class PurchaseOrder {
        -Long id
        -Long customerId
        -Long productId
        -String productName
        -int quantity
        -BigDecimal totalPrice
        -LocalDateTime orderDate
        -String status
    }

    Provider "1" -- "0..*" Product : offers
    Customer "1" -- "0..*" Subscription : creates
    Provider "1" -- "0..*" Subscription : receives
    Customer "1" -- "0..*" Review : writes
    Product "1" -- "0..*" Review : receives
    Review "1" -- "0..*" ProviderReply : responses
    Review "1" -- "0..*" ReviewReport : reports
    Customer "1" ..> "0..*" PurchaseOrder : customerId
    Product "1" ..> "0..*" PurchaseOrder : productId
```

PurchaseOrder stores customer and product identifiers directly rather than using JPA entity associations. Product names and purchase totals are retained as historical order information.

## 2. Customer MVC Class Diagram

```mermaid
classDiagram
    class CustomerPageController
    class CustomerProductPageController
    class CustomerSubscriptionPageController
    class CustomerOrderPageController
    class CustomerReviewPageController

    class CustomerService
    class ProductService
    class ProviderService
    class SubscriptionService
    class PurchaseOrderService {
        +purchase(customerId, productId, quantity)
        +getPurchaseHistory(customerId)
    }
    class ReviewService

    class CustomerRepository
    class ProductRepository
    class ProviderRepository
    class SubscriptionRepository
    class PurchaseOrderRepository
    class ReviewRepository
    class EntityManager

    CustomerPageController --> CustomerService
    CustomerProductPageController --> ProductService
    CustomerSubscriptionPageController --> SubscriptionService
    CustomerSubscriptionPageController --> ProviderService
    CustomerOrderPageController --> PurchaseOrderService
    CustomerReviewPageController --> ReviewService
    CustomerReviewPageController --> ProductService
    CustomerReviewPageController --> ReviewRepository

    CustomerService --> CustomerRepository
    ProductService --> ProductRepository
    ProviderService --> ProviderRepository
    SubscriptionService --> SubscriptionRepository
    PurchaseOrderService --> PurchaseOrderRepository
    PurchaseOrderService --> EntityManager
    ReviewService --> ReviewRepository
```

## 3. Provider MVC Components

```mermaid
classDiagram
    class ProviderProfileController
    class ProviderMvcController
    class ProviderDashboardController
    class ProviderReviewsController

    class ProviderService
    class ProductService
    class ProviderAuthorizationService
    class ProviderCustomerActivityService
    class ProviderReplyService
    class ReviewService

    class ProviderRepository
    class ProductRepository
    class ProviderReplyRepository
    class ReviewRepository
    class SubscriptionRepository

    ProviderService --> ProviderRepository
    ProductService --> ProductRepository
    ProviderReplyService --> ProviderReplyRepository
    ReviewService --> ReviewRepository

    ProviderProfileController ..> ProviderService
    ProviderMvcController ..> ProductService
    ProviderDashboardController ..> ProviderCustomerActivityService
    ProviderReviewsController ..> ProviderReplyService
```

The provider layer supports business profile management, product management, customer activity, and review responses.

## 4. Administrator MVC Components

```mermaid
classDiagram
    class AdminMvcController
    class AdminCustomerPageController

    class AdminCustomerService
    class AdminProductService
    class AdminReviewService
    class AdminStatisticsService

    class CustomerRepository
    class ProductRepository
    class ReviewRepository
    class ProviderRepository
    class SubscriptionRepository

    AdminCustomerPageController ..> AdminCustomerService
    AdminMvcController ..> AdminProductService
    AdminMvcController ..> AdminReviewService
    AdminMvcController ..> AdminStatisticsService

    AdminCustomerService --> CustomerRepository
    AdminProductService --> ProductRepository
    AdminReviewService --> ReviewRepository
```

The administrator layer supports customer management, product and review moderation, and platform statistics.

The provider and administrator diagrams summarize feature-level dependencies rather than listing every injected dependency or REST endpoint.

## 5. Repository Layer

| Repository | Managed Entity |
| --- | --- |
| CustomerRepository | Customer |
| ProviderRepository | Provider |
| ProductRepository | Product |
| SubscriptionRepository | Subscription |
| ReviewRepository | Review |
| ProviderReplyRepository | ProviderReply |
| ReviewReportRepository | ReviewReport |
| PurchaseOrderRepository | PurchaseOrder |

The repositories extend Spring Data JPA functionality to communicate with Neon PostgreSQL.

## 6. Application Architecture

```mermaid
flowchart TD
    Browser[Customer, Provider, Administrator Browser]
    Security[Spring Security]
    Controller[MVC Controllers]
    Service[Service Layer]
    Repository[JPA Repositories]
    DB[(Neon PostgreSQL)]
    View[FreeMarker Templates]

    Browser --> Security
    Security --> Controller
    Controller --> Service
    Service --> Repository
    Repository --> DB
    DB --> Repository
    Repository --> Service
    Service --> Controller
    Controller --> View
    View --> Browser
```

## 7. Customer View Mapping

| Controller | FreeMarker Template |
| --- | --- |
| CustomerPageController | customer-register.ftlh |
| CustomerPageController | customer-profile.ftlh |
| CustomerProductPageController | customer-products.ftlh |
| CustomerSubscriptionPageController | customer-subscriptions.ftlh |
| CustomerOrderPageController | customer-orders.ftlh |
| CustomerReviewPageController | customer-reviews.ftlh |

## 8. Final Iteration Changes

The final iteration introduces:

- Customer product browsing.
- Customer provider subscription management.
- Persistent purchase orders.
- Transactional inventory updates.
- Customer purchase history.
- Customer review submission.
- Integration with administrator moderation.
- Provider and administrator MVC interfaces.

## 9. Implementation Notes

- Spring Boot manages application components.
- Spring MVC controllers handle browser requests.
- FreeMarker renders dynamic application pages.
- Hibernate manages persistent entities.
- Spring Security provides authentication and role-based access.
- Purchase operations use database transactions.
- Subscription provider information is retrieved using an EntityGraph to prevent lazy-loading errors.
- Checkout is simulated.
- Customer authentication currently uses a fixed demonstration customer ID and requires further ownership enforcement.

## Related Documentation

- [Software Requirements Specification](FitDistrictSRS.md)
- [Requirements Testing Plan](TestingPlan.md)
- [Backend Documentation](../backend-api/README.md)
- [Main README](../README.md)
