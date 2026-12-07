<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Reviews | FIT DI$TRICT</title>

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

        .review-card {
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 20px;
            margin-top: 18px;
        }

        .rating {
            color: #b89500;
            font-size: 20px;
            font-weight: bold;
        }

        .badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
        }

        .pending {
            background: #fef3c7;
            color: #92400e;
        }

        .approved {
            background: #dcfce7;
            color: #166534;
        }

        .removed {
            background: #fee2e2;
            color: #991b1b;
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

        .remove {
            background: #b91c1c;
            color: white;
        }

        .approve:hover {
            background: #166534;
        }

        .remove:hover {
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
        <a href="/admin/products">Manage Products</a>
        <a href="/admin/reviews" class="active">Manage Reviews</a>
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

    <h1>Manage Reviews</h1>

    <p>
        Monitor customer feedback and moderate reviews
        across the FIT DI$TRICT marketplace.
    </p>

    <#if successMessage??>
        <div class="success" role="status">
            ${successMessage}
        </div>
    </#if>

    <section class="card">

        <p class="page-label">REVIEW MODERATION</p>

        <h2>Customer Reviews (${reviews?size})</h2>

        <#list reviews as review>

            <article class="review-card">

                <#assign status = review.moderationStatus?string>

                <span class="badge ${status?lower_case}">
                    ${status}
                </span>

                <h3>${review.customer.fullName}</h3>

                <p>
                    <strong>Product:</strong>
                    ${review.product.name}
                </p>

                <p>
                    <strong>Provider:</strong>
                    ${review.product.provider.businessName}
                </p>

                <div class="rating">
                    ${review.rating} / 5 ★
                </div>

                <p>${review.comment!''}</p>

                <div class="actions">

                    <#if status == "PENDING">

                        <form action="/admin/reviews/${review.id?c}/approve"
                              method="post">

                            <#if _csrf??>
                                <input type="hidden"
                                       name="${_csrf.parameterName}"
                                       value="${_csrf.token}">
                            </#if>

                            <button type="submit" class="approve">
                                Approve Review
                            </button>

                        </form>

                    </#if>

                    <#if status == "PENDING" || status == "APPROVED">

                        <form action="/admin/reviews/${review.id?c}/remove"
                              method="post"
                              onsubmit="return confirm('Remove this customer review?');">

                            <#if _csrf??>
                                <input type="hidden"
                                       name="${_csrf.parameterName}"
                                       value="${_csrf.token}">
                            </#if>

                            <button type="submit" class="remove">
                                Remove Review
                            </button>

                        </form>

                    </#if>

                </div>

            </article>

        <#else>

            <p>No customer reviews found.</p>

        </#list>

    </section>

</main>

</body>
</html>