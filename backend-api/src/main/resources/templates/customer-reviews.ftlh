<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fit District | Customer Reviews</title>
    <link rel="stylesheet" href="/styles.css">

    <style>
        main {
            max-width: 1000px;
            margin: 30px auto;
            padding: 25px;
        }

        .review-card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 25px;
            margin: 20px 0;
        }

        label {
            display: block;
            font-weight: bold;
            margin-top: 15px;
            margin-bottom: 8px;
        }

        select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        button {
            background: #f5c400;
            color: black;
            border: none;
            border-radius: 6px;
            padding: 14px;
            margin-top: 20px;
            font-weight: bold;
            cursor: pointer;
        }

        .success {
            background: #e4f5e8;
            color: #176b30;
            padding: 15px;
            border-radius: 6px;
        }

        .error {
            background: #ffe5e5;
            color: #b00000;
            padding: 15px;
            border-radius: 6px;
        }

        .rating {
            color: #b58b00;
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
        <a href="/customers/reviews">Reviews</a>
        <a href="/customers/profile/6">Profile</a>
    </nav>
</header>

<main>

    <h1>Customer Reviews</h1>
    <p>Share your experience with Fit District products.</p>

    <#if success??>
        <p class="success">${success}</p>
    </#if>

    <#if error??>
        <p class="error">${error}</p>
    </#if>

    <div class="review-card">

        <h2>Write a Review</h2>

        <form method="post"
              action="/customers/reviews/submit">

            <#if _csrf??>
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">
            </#if>

            <label for="productId">Select Product</label>

            <select id="productId"
                    name="productId" required>

                <#list products as product>

                    <option value="${product.id?c}">
                        ${product.name}
                    </option>

                </#list>

            </select>

            <label for="rating">Rating</label>

            <select id="rating" name="rating" required>
                <option value="5">5 - Excellent</option>
                <option value="4">4 - Good</option>
                <option value="3">3 - Average</option>
                <option value="2">2 - Fair</option>
                <option value="1">1 - Poor</option>
            </select>

            <label for="comment">Your Review</label>

            <textarea id="comment"
                      name="comment"
                      rows="5"
                      maxlength="2000"
                      placeholder="Describe your experience..."
                      required></textarea>

            <button type="submit">
                Submit Review
            </button>

        </form>

    </div>

    <h2>My Reviews</h2>

    <#list reviews as review>

        <div class="review-card">

            <h2>${review.product.name}</h2>

            <p class="rating">
                Rating: ${review.rating}/5
            </p>

            <p>${review.comment}</p>

            <p>
                Status: <strong>${review.moderationStatus}</strong>
            </p>

        </div>

    <#else>

        <div class="review-card">
            <p>You have not submitted any reviews yet.</p>
        </div>

    </#list>

</main>

</body>
</html>