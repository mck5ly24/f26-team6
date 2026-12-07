<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Products | FIT DI$TRICT</title>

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

        .card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 25px;
            margin-top: 25px;
        }

        .product-card {
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 20px;
            margin-top: 18px;
        }

        .product-card h3 {
            margin: 12px 0;
        }

        .product-card p {
            color: #666;
        }

        .badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 6px;
            background: #fef3c7;
            color: #92400e;
            font-weight: bold;
            font-size: 12px;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 20px;
        }

        button {
            border: none;
            padding: 13px 22px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
        }

        .approve {
            background: #15803d;
            color: white;
        }

        .reject {
            background: #b91c1c;
            color: white;
        }

        .approve:hover {
            background: #166534;
        }

        .reject:hover {
            background: #991b1b;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 15px;
            border-radius: 7px;
            margin-top: 20px;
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
        }
    </style>
</head>

<body>

<aside class="sidebar">

    <h2>FIT <span>DI$TRICT</span></h2>

    <p>Administrator Portal</p>

    <nav>
        <a href="/admin/dashboard">Dashboard</a>
        <a href="/admin/products" class="active">Manage Products</a>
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

    <h1>Manage Products</h1>

    <p>
        Review clothing listings submitted by providers
        before they become available to customers.
    </p>

    <#if successMessage??>
        <div class="success" role="status">
            ${successMessage}
        </div>
    </#if>

    <section class="card">

        <p class="page-label">PRODUCT MODERATION</p>

        <h2>Pending Products (${products?size})</h2>

        <#list products as product>

            <article class="product-card">

                <span class="badge">PENDING</span>

                <h3>${product.name}</h3>

                <p>
                    <strong>Provider:</strong>
                    ${product.provider.businessName}
                </p>

                <p>${product.description!''}</p>

                <p>
                    <strong>Price:</strong>
                    $${product.price?string("0.00")}
                </p>

                <p>
                    <strong>Stock Quantity:</strong>
                    ${product.stockQuantity!0}
                </p>

                <div class="actions">

                    <form action="/admin/products/${product.id?c}/approve"
                          method="post">

                        <#if _csrf??>
                            <input type="hidden"
                                   name="${_csrf.parameterName}"
                                   value="${_csrf.token}">
                        </#if>

                        <button type="submit" class="approve">
                            Approve Product
                        </button>

                    </form>

                    <form action="/admin/products/${product.id?c}/reject"
                          method="post"
                          onsubmit="return confirm('Reject this product listing?');">

                        <#if _csrf??>
                            <input type="hidden"
                                   name="${_csrf.parameterName}"
                                   value="${_csrf.token}">
                        </#if>

                        <button type="submit" class="reject">
                            Reject Product
                        </button>

                    </form>

                </div>

            </article>

        <#else>

            <p>No products are currently awaiting approval.</p>

        </#list>

    </section>

</main>

</body>
</html>