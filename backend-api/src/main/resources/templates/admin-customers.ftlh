<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Customers | FIT DI$TRICT</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f3f3f3;
            color: #171717;
        }

        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            bottom: 0;
            width: 250px;
            background: #151515;
            padding: 30px 20px;
            color: white;
        }

        .sidebar h2 {
            margin: 0;
            font-size: 24px;
        }

        .sidebar h2 span {
            color: #efc400;
        }

        .sidebar p {
            color: #aaaaaa;
            margin-bottom: 40px;
        }

        .sidebar a {
            display: block;
            padding: 15px;
            margin-bottom: 8px;
            color: white;
            text-decoration: none;
            border-radius: 7px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #efc400;
            color: black;
        }

        main {
            margin-left: 250px;
            padding: 40px;
        }

        .page-label {
            color: #9b8000;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        h1 {
            font-size: 36px;
            margin: 0 0 15px;
        }

        .page-description {
            margin-bottom: 30px;
            line-height: 1.5;
        }

        .section {
            background: white;
            border: 1px solid #dddddd;
            border-radius: 14px;
            padding: 25px;
        }

        .section h2 {
            margin-bottom: 25px;
        }

        .customer-card {
            border: 1px solid #dddddd;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .customer-card:last-child {
            margin-bottom: 0;
        }

        .customer-card h3 {
            font-size: 20px;
            margin: 15px 0;
        }

        .customer-card p {
            margin: 10px 0;
            overflow-wrap: anywhere;
        }

        .badge {
            display: inline-block;
            padding: 7px 12px;
            font-size: 12px;
            font-weight: bold;
            border-radius: 5px;
        }

        .active-status {
            background: #dcfce7;
            color: #166534;
        }

        .suspended-status {
            background: #fee2e2;
            color: #991b1b;
        }

        .other-status {
            background: #eeeeee;
            color: #555555;
        }

        button {
            border: none;
            padding: 13px 20px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
        }

        .suspend-btn {
            background: #b91c1c;
            color: white;
        }

        .suspend-btn:hover {
            background: #991b1b;
        }

        .activate-btn {
            background: #15803d;
            color: white;
        }

        .activate-btn:hover {
            background: #166534;
        }

        .actions {
            margin-top: 20px;
        }

        .success-message {
            background: #dcfce7;
            color: #166534;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 25px;
        }

        .empty-message {
            color: #666666;
        }

        @media (max-width: 700px) {
            .sidebar {
                position: relative;
                width: 100%;
            }

            main {
                margin-left: 0;
                padding: 20px;
            }
        }
    </style>

</head>

<body>

    <aside class="sidebar">

        <h2>FIT <span>DI$TRICT</span></h2>

        <p>Administrator Portal</p>

        <nav>
            <a href="/admin/dashboard">Dashboard</a>

            <a href="/admin/products">Manage Products</a>

            <a href="/admin/reviews">Manage Reviews</a>

            <a href="/admin/customers" class="active">
                Manage Customers
            </a>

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

        <h1>Manage Customers</h1>

        <p class="page-description">
            Monitor customer accounts and manage account
            statuses across the FIT DI$TRICT marketplace.
        </p>

        <#if successMessage??>
            <div class="success-message">
                ${successMessage}
            </div>
        </#if>

        <section class="section">

            <p class="page-label">CUSTOMER MANAGEMENT</p>

            <h2>Customer Accounts (${customers?size})</h2>

            <#list customers as customer>

                <article class="customer-card">

                    <#assign status = customer.accountStatus!"UNKNOWN">

                    <#if status == "ACTIVE">

                        <span class="badge active-status">
                            ACTIVE
                        </span>

                    <#elseif status == "SUSPENDED">

                        <span class="badge suspended-status">
                            SUSPENDED
                        </span>

                    <#else>

                        <span class="badge other-status">
                            ${status}
                        </span>

                    </#if>

                    <h3>${customer.fullName!""}</h3>

                    <p>
                        <strong>Customer ID:</strong>
                        ${customer.customerId}
                    </p>

                    <p>
                        <strong>Email:</strong>
                        ${customer.email!"Not provided"}
                    </p>

                    <p>
                        <strong>Phone Number:</strong>
                        ${customer.phoneNumber!"Not provided"}
                    </p>

                    <p>
                        <strong>Style Preference:</strong>
                        ${customer.stylePreference!"Not specified"}
                    </p>

                    <div class="actions">

                        <#if status == "ACTIVE">

                            <form
                                action="/admin/customers/${customer.customerId?c}/suspend"
                                method="post"
                                onsubmit="return confirm('Are you sure you want to suspend this customer account?');">

                                <input type="hidden"
                                    name="${_csrf.parameterName}"
                                    value="${_csrf.token}">

                                <button type="submit"
                                    class="suspend-btn">

                                    Suspend Account

                                </button>

                            </form>

                        <#elseif status == "SUSPENDED">

                            <form
                                action="/admin/customers/${customer.customerId?c}/activate"
                                method="post">

                                <input type="hidden"
                                    name="${_csrf.parameterName}"
                                    value="${_csrf.token}">

                                <button type="submit"
                                    class="activate-btn">

                                    Reactivate Account

                                </button>

                            </form>

                        </#if>

                    </div>

                </article>

            <#else>

                <p class="empty-message">
                    No customer accounts have been registered.
                </p>

            </#list>

        </section>

    </main>

</body>

</html>