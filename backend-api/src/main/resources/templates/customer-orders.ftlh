<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fit District | Purchase History</title>
    <link rel="stylesheet" href="/styles.css">

    <style>
        main {
            max-width: 1200px;
            margin: 30px auto;
            padding: 25px;
        }

        .order-card {
            background: white;
            border: 1px solid #ddd;
            border-left: 5px solid #f5c400;
            border-radius: 10px;
            padding: 25px;
            margin: 20px 0;
        }

        .order-card p {
            margin: 8px 0;
        }

        .success {
            background: #e4f5e8;
            color: #176b30;
            padding: 15px;
            margin: 20px 0;
            border-radius: 6px;
        }

        .status {
            color: green;
            font-weight: bold;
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
        <a href="/customers/orders">Purchase History</a>
        <a href="/customers/profile/6">Profile</a>
        <a href="/customers/reviews">Reviews</a>
    </nav>
</header>

<main>

    <h1>Purchase History</h1>
    <p>View your Fit District clothing purchases.</p>

    <#if success??>
        <div class="success">${success}</div>
    </#if>

    <#list orders as order>

        <div class="order-card">

            <h2>${order.productName}</h2>

            <p>Order #${order.id?c}</p>

            <p>Quantity: ${order.quantity}</p>

            <p>
                Total:
                $${order.totalPrice?string["0.00"]}
            </p>

            <p class="status">
                Status: ${order.status}
            </p>

        </div>

    <#else>

        <div class="order-card">
            <h2>No purchases yet</h2>
            <p>Browse our products to place an order.</p>

            <a href="/customers/products">
                Browse Products
            </a>
        </div>

    </#list>

</main>

</body>
</html>