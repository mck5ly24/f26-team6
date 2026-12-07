<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Fit District | Customer Profile</title>

    <link rel="stylesheet" href="/styles.css">

    <style>
        .customer-nav {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            flex-wrap: wrap;
            gap: 20px;
        }

        .customer-nav a {
            margin: 0;
        }

        .customer-nav .logout-form {
            display: inline-flex;
            align-items: center;
            margin: 0;
            padding: 0;
            width: auto;
            background: transparent;
            border: none;
            box-shadow: none;
        }

        .customer-nav .logout-btn {
            background: #b91c1c;
            color: white;
            border: none;
            border-radius: 7px;
            padding: 12px 20px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            width: auto;
            margin: 0;
        }

        .customer-nav .logout-btn:hover {
            background: #991b1b;
        }

        @media (max-width: 600px) {
            .customer-nav {
                justify-content: center;
                gap: 12px;
            }
        }
    </style>

</head>

<body>

    <header>

        <div class="logo">
            <h1>Fit District</h1>
            <p>Discover. Compare. Save.</p>
        </div>

        <nav class="customer-nav">

            <a href="/customers/register">Register</a>
            <a href="/customers/products">Products</a>
            <a href="/customers/subscriptions">Subscriptions</a>
            <a href="/customers/orders">Purchase History</a>
            <a href="/customers/reviews">Reviews</a>

            <a href="/customers/profile/${customer.customerId?c}">
                Profile
            </a>

            <#if _csrf??>

                <form action="/logout"
                      method="post"
                      class="logout-form">

                    <input type="hidden"
                           name="${_csrf.parameterName}"
                           value="${_csrf.token}">

                    <button type="submit" class="logout-btn">
                        Logout
                    </button>

                </form>

            </#if>

        </nav>

    </header>

    <main>

        <section class="page-section">

            <p class="eyebrow">YOUR ACCOUNT.</p>

            <h2>Customer Profile</h2>

            <p>
                Manage your Fit District customer information.
            </p>

        </section>

        <section class="profile-container">

            <#-- Display success message -->
            <#if success??>

                <div class="success-message" role="status">
                    <p>${success}</p>
                </div>

            </#if>

            <#-- Display error message -->
            <#if error??>

                <div class="error-message" role="alert">
                    <p>${error}</p>
                </div>

            </#if>

            <h3>Account Information</h3>

            <p>
                <strong>Customer ID:</strong>
                ${customer.customerId?c}
            </p>

            <p>
                <strong>Account Status:</strong>
                ${(customer.accountStatus!'ACTIVE')}
            </p>

            <form
                id="profileForm"
                action="/customers/profile/${customer.customerId?c}"
                method="post"
            >

                <#-- CSRF token if enabled -->
                <#if _csrf??>

                    <input
                        type="hidden"
                        name="${_csrf.parameterName}"
                        value="${_csrf.token}"
                    >

                </#if>

                <label for="fullName">
                    Full Name
                </label>

                <input
                    type="text"
                    id="fullName"
                    name="fullName"
                    value="${(customer.fullName!'')}"
                    placeholder="Enter your full name"
                    required
                >

                <label for="email">
                    Email
                </label>

                <input
                    type="email"
                    id="email"
                    name="email"
                    value="${(customer.email!'')}"
                    placeholder="Enter your email"
                    required
                >

                <label for="phoneNumber">
                    Phone Number
                </label>

                <input
                    type="tel"
                    id="phoneNumber"
                    name="phoneNumber"
                    value="${(customer.phoneNumber!'')}"
                    placeholder="Enter your phone number"
                >

                <label for="stylePreference">
                    Style Preference
                </label>

                <select
                    id="stylePreference"
                    name="stylePreference"
                >

                    <option value="">
                        Select your style
                    </option>

                    <#list ["Streetwear", "Casual", "Athletic", "Formal"] as style>

                        <option
                            value="${style}"
                            <#if (customer.stylePreference!'') == style>
                                selected
                            </#if>
                        >
                            ${style}
                        </option>

                    </#list>

                </select>

                <button type="submit">
                    Save Profile
                </button>

            </form>

        </section>

    </main>

    <footer>
        <p>&copy; 2026 Fit District</p>
    </footer>

</body>

</html>