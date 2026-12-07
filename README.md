
# FIT DI$TRICT — Team 6

**Your Style. Your District.**

Discover. Compare. Save.

## Live Application

[Launch Fit District](https://fit-district-api.onrender.com)

## Team Members

- Cameron Wilkerson — Customer functionality
- RJ Hester — Provider and System Administrator functionality

## Project Description

Fit District is a full-stack clothing marketplace designed to bring multiple retail stores together in one application.

The platform primarily targets shoppers between the ages of 18 and 30 who want to discover trending clothing, compare products, and save time while shopping.

Customers can manage profiles, browse clothing products, subscribe to retailers, place simulated purchases, view purchase history, and submit product reviews.

Providers can manage their business profiles, clothing products, customer activity, and review responses.

System administrators manage customer accounts, moderate products and reviews, and view platform statistics.

## Technologies Used

### Frontend

- HTML
- CSS
- JavaScript
- FreeMarker templates

### Backend

- Java 21
- Spring Boot
- Spring MVC
- Spring Security
- Spring Data JPA
- Hibernate
- Maven

### Database and Deployment

- PostgreSQL
- Neon Database
- Docker
- Render
- Git and GitHub

## Application Functionality

### Customer — Cameron Wilkerson

1. Create and modify customer profiles.
2. Browse approved clothing products.
3. Subscribe and unsubscribe from clothing providers.
4. Purchase clothing and view purchase history.
5. Submit product ratings and reviews.

Customer purchases are saved in PostgreSQL, and available inventory is automatically updated when an order is placed.

Customer reviews are submitted for administrator moderation.

### Provider — RJ Hester

1. Create, modify, and remove provider profiles.
2. Create clothing products.
3. Manage existing products and inventory.
4. View customer activity statistics.
5. Respond to customer reviews.

### System Administrator — RJ Hester

1. Manage customer account access.
2. Moderate clothing products.
3. Moderate customer reviews.
4. View platform usage statistics.

## Project Architecture

The application follows the Model-View-Controller architecture.

Browser
→ MVC Controller
→ Service
→ Repository
→ PostgreSQL Database

The MVC controllers handle browser requests. Services implement business logic, repositories communicate with the database, and FreeMarker templates display application information to users.

## Project Structure

| Folder or File | Description |
| --- | --- |
| backend-api/ | Spring Boot backend and MVC application |
| backend-api/src/main/java/ | Controllers, services, entities, repositories, and security configuration |
| backend-api/src/main/resources/templates/ | Customer, provider, administrator, and login pages |
| backend-api/src/main/resources/static/ | CSS, JavaScript, and static application resources |
| backend-api/src/test/ | Application test source files |
| backend-api/README.md | Backend documentation and implementation mappings |
| docs/ | Software requirements, UML diagrams, testing plan, and supporting documentation |
| high-fidelity-prototype/ | Original customer and provider frontend prototypes |
| README.md | Main project overview |

## Customer Application Pages

| Page | Route |
| --- | --- |
| Login | /login |
| Customer Registration | /customers/register |
| Customer Profile | /customers/profile/{id} |
| Browse Products | /customers/products |
| Subscriptions | /customers/subscriptions |
| Purchase History | /customers/orders |
| Customer Reviews | /customers/reviews |

## Database Integration

Fit District uses Neon PostgreSQL for persistent data storage.

The application stores and retrieves information related to:

- Customers
- Providers
- Products
- Subscriptions
- Reviews
- Provider review responses
- Purchase orders

Spring Data JPA and Hibernate manage interactions between Java entities and PostgreSQL.

Purchase operations use database transactions to coordinate inventory updates and order creation.

## Running the Application Locally

### Requirements

- Java 21 or a compatible JDK
- Maven
- Access to the Neon PostgreSQL database

### Clone the Repository

    git clone https://github.com/mck5ly24/f26-team6.git
    cd f26-team6/backend-api

### Environment Variables

Configure the following environment variables before running the application:

- SPRING_DATASOURCE_URL
- SPRING_DATASOURCE_USERNAME
- SPRING_DATASOURCE_PASSWORD
- APP_ADMIN_USERNAME
- APP_ADMIN_PASSWORD
- APP_USER_USERNAME
- APP_USER_PASSWORD
- APP_PROVIDER_USERNAME
- APP_PROVIDER_PASSWORD
- APP_PROVIDER_EMAIL

Database credentials and account passwords must not be committed to GitHub.

### Start Spring Boot

    mvn spring-boot:run

Open the application at:

http://localhost:8080/login

## Project Documentation

- [Software Requirements Specification](docs/FitDistrictSRS.md)
- [UML Class Diagram](docs/FitDistrict-UML.md)
- [Requirements Testing Plan](docs/TestingPlan.md)
- [Backend Documentation](backend-api/README.md)

## Final Iteration

The final iteration integrates customer, provider, and administrator functionality into a Spring Boot MVC application with persistent PostgreSQL storage.

Development contributions are tracked through GitHub commits, milestones, issues, and pull requests.

[Final Iteration Milestone](https://github.com/mck5ly24/f26-team6/milestone/4)

## Known Limitations

- Checkout is simulated and does not process real financial transactions.
- Customer demonstration authentication currently uses a fixed customer ID.
- Individual customer authentication and ownership enforcement require improvement.
- Final provider, administrator, security, and performance testing must be completed.

## Course Information

- University of North Carolina at Greensboro
- CSC 340
- Team 6
- Fall 2026
