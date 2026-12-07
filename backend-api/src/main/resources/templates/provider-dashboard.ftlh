<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Dashboard | FIT DI$TRICT</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            color: #141414;
        }

        .sidebar {
            width: 250px;
            background: #141414;
            color: white;
            position: fixed;
            height: 100vh;
            padding: 30px 20px;
        }

        .sidebar h2 {
            margin: 0;
        }

        .sidebar h2 span {
            color: #efc400;
        }

        .sidebar p {
            color: #aaa;
        }

        .sidebar nav {
            margin-top: 40px;
        }

        .sidebar nav a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 15px;
            margin-bottom: 8px;
            border-radius: 7px;
        }

        .sidebar nav a:hover,
        .sidebar nav a.active {
            background: #efc400;
            color: black;
        }

        main {
            margin-left: 250px;
            padding: 40px;
        }

        .page-label {
            color: #967b00;
            letter-spacing: 2px;
            font-size: 13px;
            font-weight: bold;
        }

        h1 {
            font-size: 36px;
            margin: 8px 0;
        }

        .stats-grid,
        .action-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-top: 25px;
        }

        .card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 25px;
        }

        .card h2 {
            font-size: 32px;
            margin: 10px 0;
        }

        .card p {
            color: #666;
        }

        .action-card {
            text-decoration: none;
            color: #141414;
        }

        .action-card:hover {
            border-color: #efc400;
        }

        .action-card span {
            color: #967b00;
            font-weight: bold;
        }

        .section {
            margin-top: 35px;
        }

        .review {
            padding: 15px 0;
            border-bottom: 1px solid #ddd;
        }

        @media (max-width: 750px) {
            .sidebar {
                position: static;
                width: 100%;
                height: auto;
            }

            main {
                margin-left: 0;
                padding: 20px;
            }

            .stats-grid,
            .action-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<aside class="sidebar">
    <h2>FIT <span>DI$TRICT</span></h2>
    <p>Provider Portal</p>

    <nav>
    <a href="/provider/dashboard" class="active">Dashboard</a>
    <a href="/provider/profile">My Profile</a>
    <a href="/provider/products">Manage Products</a>
    <a href="/provider/reviews">Reviews</a>
    </nav>

        <form action="/logout" method="post"
              style="margin-top: 25px;">

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}">

            <button type="submit"
                    style="width: 100%;
                           background: #b91c1c;
                           color: white;
                           border: none;
                           border-radius: 7px;
                           padding: 14px;
                           font-size: 14px;
                           font-weight: bold;
                           cursor: pointer;">
                Logout
            </button>

        </form>

</aside>

<main>

    <p class="page-label">PROVIDER PORTAL</p>

    <h1>Dashboard</h1>

    <p>Welcome back, ${provider.businessName}.</p>

    <section class="stats-grid">

        <div class="card">
            <p>Total Products</p>
            <h2>${totalProducts}</h2>
            <span>Your clothing listings</span>
        </div>

        <div class="card">
            <p>Active Subscribers</p>
            <h2>${activeSubscribers}</h2>
            <span>Customers following your store</span>
        </div>

        <div class="card">
            <p>Approved Reviews</p>
            <h2>${totalReviews}</h2>
            <span>Customer feedback</span>
        </div>

        <div class="card">
            <p>Average Rating</p>
            <h2>${averageRating?string("0.0")} / 5</h2>
            <span style="color: #b89500;">★★★★★</span>
        </div>

    </section>

    <section class="section">

        <p class="page-label">MANAGE YOUR STORE</p>
        <h2>Quick Actions</h2>

        <div class="action-grid">

            <a href="/provider/products"
               class="card action-card">
                <h3>Manage Products</h3>
                <p>Add, edit, or remove clothing listings.</p>
                <span>Manage Products →</span>
            </a>

            <a href="#reviews"
               class="card action-card">
                <h3>Customer Activity</h3>
                <p>View customer feedback and ratings.</p>
                <span>View Activity →</span>
            </a>

        </div>

    </section>

    <section class="section card" id="reviews">

        <p class="page-label">CUSTOMER ACTIVITY</p>
        <h2>Recent Reviews</h2>

        <#list activity as review>

            <div class="review">
                <strong>${review.customerName()}</strong>

                <p>${review.productName()}</p>

                <p>Rating: ${review.rating()} / 5</p>

                <p>${review.comment()!""}</p>
            </div>

        <#else>

            <p>No approved reviews yet.</p>

        </#list>

    </section>

</main>

</body>
</html>