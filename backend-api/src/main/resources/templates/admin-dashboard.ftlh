<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | FIT DI$TRICT</title>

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

        nav {
            margin-top: 40px;
        }

        nav a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 15px;
            margin-bottom: 8px;
            border-radius: 7px;
        }

        nav a:hover,
        nav a.active {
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
            color: #141414;
            text-decoration: none;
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

        .pending {
            display: inline-block;
            background: #fef3c7;
            color: #92400e;
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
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
    <p>Administrator Portal</p>

    <nav>
        <a href="/admin/dashboard" class="active">Dashboard</a>
        <a href="/admin/products">Manage Products</a>
        <a href="/admin/reviews">Manage Reviews</a>
        <a href="/admin/customers">Manage Customers</a>
        <a href="/admin/statistics">Statistics</a>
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

    <p class="page-label">ADMINISTRATOR PORTAL</p>

    <h1>Admin Dashboard</h1>

    <p>Monitor and manage the FIT DI$TRICT marketplace.</p>

    <section class="stats-grid">

        <div class="card">
            <p>Pending Products</p>

            <h2>${pendingProductCount}</h2>

            <span class="pending">Awaiting Moderation</span>
        </div>

        <div class="card">
            <p>Pending Reviews</p>

            <h2>${pendingReviewCount}</h2>

            <span class="pending">Awaiting Moderation</span>
        </div>

        <#list statistics as name, value>

            <div class="card">

                <p>${name}</p>

                <h2>${value}</h2>

                <span>Live marketplace data</span>

            </div>

        </#list>

    </section>

    <section class="section">

        <p class="page-label">MARKETPLACE MANAGEMENT</p>

        <h2>Quick Actions</h2>

        <div class="action-grid">

            <a href="/admin/products" class="card action-card">

                <h3>Moderate Products</h3>

                <p>Approve or reject clothing listings submitted by providers.</p>

                <span>Manage Products →</span>

            </a>

            <a href="/admin/reviews" class="card action-card">

                <h3>Moderate Reviews</h3>

                <p>Approve or remove customer feedback.</p>

                <span>Manage Reviews →</span>

            </a>

            <a href="/admin/statistics" class="card action-card">

                <h3>Platform Statistics</h3>

                <p>View marketplace activity and system usage.</p>

                <span>View Statistics →</span>

            </a>

        </div>

    </section>

</main>

</body>
</html>