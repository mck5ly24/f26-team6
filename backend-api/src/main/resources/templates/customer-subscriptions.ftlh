<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fit District | Subscriptions</title>
    <link rel="stylesheet" href="/styles.css">

    <style>
        main {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
        }

        .provider-grid {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 25px 0;
        }

        .provider-card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 25px;
        }

        button {
            background: #f5c400;
            color: black;
            border: none;
            padding: 12px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 15px;
        }

        .unsubscribe {
            background: #bd2020;
            color: white;
        }

        .success {
            color: green;
            padding: 15px;
        }

        .error {
            color: red;
            padding: 15px;
        }
    </style>
</head>

<body>

<header>
    <div class="logo">
        <h1>Fit District</h1>
        <p>Discover. Compare. Save.</p>
    </div>

    <nav>
        <a href="/customers/products">Products</a>
        <a href="/customers/subscriptions">Subscriptions</a>
        <a href="/customers/profile/6">Profile</a>
        <a href="/customers/orders">Purchase History</a>
        <a href="/customers/reviews">Reviews</a>
    </nav>
</header>

<main>

    <h1>Provider Subscriptions</h1>
    <p>Follow your favorite clothing retailers.</p>

    <#if success??>
        <p class="success">${success}</p>
    </#if>

    <#if error??>
        <p class="error">${error}</p>
    </#if>

    <h2>Available Providers</h2>

    <div class="provider-grid">

        <#list providers as provider>

            <div class="provider-card">

                <h2>${provider.businessName}</h2>
                <p>${provider.description!""}</p>

                <form method="post"
                      action="/customers/subscriptions/subscribe">

                    <input type="hidden"
                           name="providerId"
                           value="${provider.id?c}">

                    <#if _csrf??>
                        <input type="hidden"
                               name="${_csrf.parameterName}"
                               value="${_csrf.token}">
                    </#if>

                    <button type="submit">Subscribe</button>

                </form>

            </div>

        <#else>
            <p>No providers available.</p>
        </#list>

    </div>

    <h2>My Subscriptions</h2>

    <div class="provider-grid">

        <#list subscriptions as subscription>

            <div class="provider-card">

                <h2>${subscription.provider.businessName}</h2>
                <p>Status: ${subscription.status}</p>

                <form method="post"
                      action="/customers/subscriptions/unsubscribe">

                    <input type="hidden"
                           name="subscriptionId"
                           value="${subscription.subscriptionId?c}">

                    <#if _csrf??>
                        <input type="hidden"
                               name="${_csrf.parameterName}"
                               value="${_csrf.token}">
                    </#if>

                    <button class="unsubscribe" type="submit">
                        Unsubscribe
                    </button>

                </form>

            </div>

        <#else>
            <p>You have no subscriptions yet.</p>
        </#list>

    </div>

</main>

</body>
</html>