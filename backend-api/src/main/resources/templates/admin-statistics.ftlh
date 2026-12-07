<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Platform Statistics | FIT DI$TRICT</title>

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
            top: 0;
            bottom: 0;
            padding: 30px 20px;
            overflow-y: auto;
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

        .logout-form {
            margin-top: 25px;
        }

        .logout-btn {
            width: 100%;
            background: #b91c1c;
            color: white;
            border: none;
            border-radius: 7px;
            padding: 14px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #991b1b;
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

        .page-description {
            line-height: 1.6;
            color: #555;
        }

        .section-heading {
            margin-top: 40px;
            margin-bottom: 18px;
        }

        .section-heading h2 {
            font-size: 24px;
            margin: 8px 0;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .stat-card {
            background: white;
            border: 1px solid #ddd;
            border-top: 4px solid #efc400;
            border-radius: 12px;
            padding: 25px;
        }

        .stat-card.success {
            border-top-color: #16a34a;
        }

        .stat-card.warning {
            border-top-color: #efc400;
        }

        .stat-card.danger {
            border-top-color: #b91c1c;
        }

        .stat-card p {
            color: #666;
            font-size: 16px;
            margin: 0 0 15px;
        }

        .stat-card h2 {
            font-size: 36px;
            margin: 12px 0;
        }

        .stat-card span {
            color: #666;
            font-size: 14px;
            line-height: 1.5;
        }

        .card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 25px;
            margin-top: 35px;
        }

        .live-badge {
            background: #dcfce7;
            color: #166534;
            display: inline-block;
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
        }

        .refresh-btn {
            display: inline-block;
            background: #efc400;
            color: #151515;
            padding: 10px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: bold;
        }

        .refresh-btn:hover {
            background: #d8b000;
        }

        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: 20px;
        }

        @media (max-width: 750px) {

            .sidebar {
                position: static;
                width: 100%;
            }

            main {
                margin-left: 0;
                padding: 20px;
            }

            .stats-grid {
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

            <a href="/admin/dashboard">
                Dashboard
            </a>

            <a href="/admin/products">
                Manage Products
            </a>

            <a href="/admin/reviews">
                Manage Reviews
            </a>

            <a href="/admin/customers">
                Manage Customers
            </a>

            <a href="/admin/statistics" class="active">
                Statistics
            </a>

        </nav>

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

    </aside>

    <main>

        <p class="page-label">ADMINISTRATOR PORTAL</p>

        <h1>Platform Statistics</h1>

        <p class="page-description">
            Monitor marketplace activity, customer engagement,
            and content moderation across FIT DI$TRICT.
        </p>

        <div class="toolbar">

            <span class="live-badge">
                LIVE DATABASE STATISTICS
            </span>

            <a href="/admin/statistics" class="refresh-btn">
                Refresh Statistics
            </a>

        </div>

        <#-- Reusable statistics card -->

        <#macro statCard label key description status="">

            <article class="stat-card ${status}">

                <p>${label}</p>

                <h2>${(statistics[key])!0}</h2>

                <span>${description}</span>

            </article>

        </#macro>

        <!-- Marketplace Overview -->

        <div class="section-heading">

            <p class="page-label">MARKETPLACE OVERVIEW</p>

            <h2>Platform Activity</h2>

        </div>

        <section class="stats-grid">

            <@statCard
                label="Total Providers"
                key="totalProviders"
                description="Registered clothing businesses"
            />

            <@statCard
                label="Total Customers"
                key="totalCustomers"
                description="Registered customer accounts"
            />

            <@statCard
                label="Total Products"
                key="totalProducts"
                description="All marketplace product listings"
            />

            <@statCard
                label="Active Subscriptions"
                key="activeSubscriptions"
                description="Active customer and provider connections"
                status="success"
            />

        </section>

        <!-- Product Moderation -->

        <div class="section-heading">

            <p class="page-label">PRODUCT MANAGEMENT</p>

            <h2>Product Moderation</h2>

        </div>

        <section class="stats-grid">

            <@statCard
                label="Approved Products"
                key="approvedProducts"
                description="Products approved by administrators"
                status="success"
            />

            <@statCard
                label="Pending Products"
                key="pendingProducts"
                description="Products awaiting administrator approval"
                status="warning"
            />

            <@statCard
                label="Rejected Products"
                key="rejectedProducts"
                description="Products rejected during moderation"
                status="danger"
            />

        </section>

        <!-- Customer Management -->

        <div class="section-heading">

            <p class="page-label">CUSTOMER MANAGEMENT</p>

            <h2>Customer Accounts</h2>

        </div>

        <section class="stats-grid">

            <@statCard
                label="Active Customers"
                key="activeCustomers"
                description="Accounts marked as active"
                status="success"
            />

            <@statCard
                label="Suspended Customers"
                key="suspendedCustomers"
                description="Accounts marked as suspended"
                status="danger"
            />

        </section>

        <!-- Review Moderation -->

        <div class="section-heading">

            <p class="page-label">CUSTOMER FEEDBACK</p>

            <h2>Review Moderation</h2>

        </div>

        <section class="stats-grid">

            <@statCard
                label="Total Reviews"
                key="totalReviews"
                description="All submitted customer reviews"
            />

            <@statCard
                label="Approved Reviews"
                key="approvedReviews"
                description="Reviews approved by administrators"
                status="success"
            />

            <@statCard
                label="Pending Reviews"
                key="pendingReviews"
                description="Reviews awaiting moderation"
                status="warning"
            />

            <@statCard
                label="Removed Reviews"
                key="removedReviews"
                description="Reviews removed during moderation"
                status="danger"
            />

        </section>

        <!-- System Information -->

        <section class="card">

            <p class="page-label">SYSTEM INFORMATION</p>

            <h2>About These Statistics</h2>

            <p>
                These statistics are calculated using live data
                from the FIT DI$TRICT PostgreSQL database.
            </p>

            <p>
                All values are retrieved when the page loads.
                Select Refresh Statistics to retrieve updated
                marketplace information.
            </p>

        </section>

    </main>

</body>

</html>