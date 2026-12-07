<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Reviews | FIT DI$TRICT</title>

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

        nav a:hover, nav a.active {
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

        .rating {
            color: #b89500;
            font-weight: bold;
            font-size: 20px;
        }

        .product-name {
            color: #666;
        }

        .reply {
            background: #f7f7f7;
            border-left: 4px solid #efc400;
            padding: 15px;
            margin-top: 15px;
            border-radius: 5px;
        }

        textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font: inherit;
            min-height: 90px;
            resize: vertical;
            margin-top: 15px;
        }

        button {
            background: #efc400;
            border: none;
            padding: 14px 24px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 12px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 15px;
            border-radius: 6px;
            margin-top: 20px;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 15px;
            border-radius: 6px;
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
    <p>Provider Portal</p>

    <nav>
        <a href="/provider/dashboard">Dashboard</a>
        <a href="/provider/profile">My Profile</a>
        <a href="/provider/products">Manage Products</a>
        <a href="/provider/reviews" class="active">Reviews</a>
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

    <h1>Customer Reviews</h1>

    <p>View customer feedback and respond to reviews
       on your clothing products.</p>

    <#if successMessage??>
        <div class="success" role="status">
            ${successMessage}
        </div>
    </#if>

    <#if errorMessage??>
        <div class="error" role="alert">
            ${errorMessage}
        </div>
    </#if>

    <#list reviews as review>

        <section class="card">

            <p class="page-label">CUSTOMER FEEDBACK</p>

            <h2>${review.customerName()}</h2>

            <p class="product-name">
                ${review.productName()}
            </p>

            <div class="rating">
                ${review.rating()} / 5 ★
            </div>

            <p>${review.comment()!''}</p>

            <#assign hasReply = false>

            <#list replies as reply>

                <#if reply.review.id == review.reviewId()>

                    <#assign hasReply = true>

                    <div class="reply">
                        <strong>Your Reply</strong>
                        <p>${reply.message}</p>
                    </div>

                </#if>

            </#list>

            <#if !hasReply>

                <form action="/provider/reviews/${review.reviewId()?c}/reply"
                      method="post">

                    <#if _csrf??>
                        <input type="hidden"
                               name="${_csrf.parameterName}"
                               value="${_csrf.token}">
                    </#if>

                    <label for="reply-${review.reviewId()?c}">
                        Reply to customer
                    </label>

                    <textarea
                        id="reply-${review.reviewId()?c}"
                        name="message"
                        placeholder="Write your response..."
                        required></textarea>

                    <button type="submit">
                        Post Reply
                    </button>

                </form>

            </#if>

        </section>

    <#else>

        <section class="card">
            <h2>No reviews yet</h2>
            <p>Approved customer reviews will appear here.</p>
        </section>

    </#list>

</main>

</body>
</html>