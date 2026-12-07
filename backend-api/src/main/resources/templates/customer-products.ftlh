<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fit District | Browse Products</title>
    <link rel="stylesheet" href="/styles.css">

    <style>
        .product-grid {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            padding: 30px;
        }

        .product-card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 20px;
        }

        .product-card img {
            width: 100%;
            height: 220px;
            object-fit: contain;
        }

        .price {
            font-size: 22px;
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
        <a href="/customers/profile/6">Profile</a>
        <a href="/customers/subscriptions">Subscriptions</a>
    </nav>
</header>

<main>
    <h1>Browse Clothing</h1>
    <p>Discover clothing from our retail providers.</p>

    <div class="product-grid">

        <#list products as product>

            <div class="product-card">

                <#if product.imageUrl?? && product.imageUrl?has_content>
                    <img src="${product.imageUrl}"
                         alt="${product.name}">
                </#if>

                <h2>${product.name}</h2>

                <p>${product.description!""}</p>

                <p class="price">
                    $${product.price?string["0.00"]}
                </p>

                <p>Size: ${product.size!"N/A"}</p>

                <p>Available: ${product.stockQuantity}</p>

            </div>

        <#else>

            <p>No approved products are available.</p>

        </#list>

    </div>
</main>

</body>
</html>