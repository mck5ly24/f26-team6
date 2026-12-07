<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Products | FIT DI$TRICT</title>

    <link rel="stylesheet" href="/css/styles.css">

    <style>
        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 15px;
            margin-bottom: 8px;
            border-radius: 7px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #efc400;
            color: black;
        }

        .provider-product-card {
            margin-bottom: 18px;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background: white;
        }

        .provider-product-info h3 {
            margin: 12px 0 6px;
        }

        .provider-product-info p {
            color: #666;
            margin-bottom: 12px;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-badge.approved {
            background: #dcfce7;
            color: #166534;
        }

        .status-badge.pending {
            background: #fef3c7;
            color: #92400e;
        }

        .status-badge.rejected {
            background: #fee2e2;
            color: #991b1b;
        }

        .product-price {
            display: block;
            font-size: 20px;
            margin: 12px 0;
        }

        .product-stock {
            color: #666;
            font-size: 14px;
        }

        .product-actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
            margin-top: 18px;
        }

        .product-actions a {
            text-decoration: none;
            display: inline-block;
        }

        .product-actions form {
            margin: 0;
        }

        .delete-btn {
            background: #b91c1c;
            color: white;
            border: none;
            padding: 13px 20px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
        }

        .delete-btn:hover {
            background: #991b1b;
        }

        .success-message {
            background: #dcfce7;
            color: #166534;
            padding: 15px;
            margin: 20px 0;
            border-radius: 7px;
        }

        .error-message {
            background: #fee2e2;
            color: #991b1b;
            padding: 15px;
            margin: 20px 0;
            border-radius: 7px;
        }
    </style>

</head>

<body>

    <aside class="sidebar">

        <div class="sidebar-logo">
            <h2>FIT <span>DI$TRICT</span></h2>
            <p>Provider Portal</p>
        </div>

        <nav>
            <a href="/provider/dashboard">Dashboard</a>
            <a href="/provider/profile">My Profile</a>
            <a href="/provider/products" class="active">
                Manage Products
            </a>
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


        <div class="sidebar-bottom">
            <p>Provider Dashboard</p>
        </div>

    </aside>

    <main class="dashboard">

        <header class="dashboard-header">

            <div>
                <p class="page-label">PROVIDER PORTAL</p>
                <h1>Manage Products</h1>
                <p>View and manage your FIT DI$TRICT product listings.</p>
            </div>

            <button class="primary-btn"
                    id="showAddProduct"
                    type="button">
                + Add Product
            </button>

        </header>

        <#if successMessage??>
            <div class="success-message" role="status">
                ${successMessage}
            </div>
        </#if>

        <#if errorMessage??>
            <div class="error-message" role="alert">
                ${errorMessage}
            </div>
        </#if>

        <!-- Add Product Form -->

        <section class="dashboard-section add-product-section"
                 id="addProductSection"
                 style="display: none;">

            <div class="section-title">

                <div>
                    <p class="page-label">NEW LISTING</p>
                    <h2>Add Product</h2>
                </div>

                <button type="button"
                        class="close-btn"
                        id="closeAddProduct">
                    ×
                </button>

            </div>

            <form id="addProductForm"
                  class="product-form"
                  action="/provider/products"
                  method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <div class="form-group">

                    <label for="productName">
                        Product Name
                    </label>

                    <input type="text"
                           id="productName"
                           name="name"
                           required>

                </div>

                <div class="form-group">

                    <label for="productPrice">
                        Price ($)
                    </label>

                    <input type="number"
                           id="productPrice"
                           name="price"
                           min="0"
                           step="0.01"
                           required>

                </div>

                <div class="form-group">

                    <label for="productStock">
                        Stock Quantity
                    </label>

                    <input type="number"
                           id="productStock"
                           name="stockQuantity"
                           min="0"
                           required>

                </div>

                <div class="form-group full-width">

                    <label for="productDescription">
                        Description
                    </label>

                    <textarea id="productDescription"
                              name="description"></textarea>

                </div>

                <div class="full-width">

                    <button type="submit" class="primary-btn">
                        Save Product
                    </button>

                </div>

            </form>

        </section>

        <!-- Product Listings -->

        <section class="dashboard-section">

            <div class="section-title">

                <div>
                    <p class="page-label">YOUR STORE</p>
                    <h2>Product Listings (${products?size})</h2>
                </div>

            </div>

            <#if products?has_content>

                <#list products as product>

                    <article class="provider-product-card">

                        <div class="provider-product-info">

                            <#assign status =
                                product.moderationStatus?string>

                            <span class="status-badge ${status?lower_case}">
                                ${status}
                            </span>

                            <h3>${product.name}</h3>

                            <p>${product.description!''}</p>

                            <strong class="product-price">
                                $${product.price?string("0.00")}
                            </strong>

                            <span class="product-stock">
                                Stock: ${product.stockQuantity!0}
                            </span>

                            <div class="product-actions">

                                <a href="/provider/products/${product.id?c}/edit"
                                   class="primary-btn">

                                    Edit Product

                                </a>

                                <form action="/provider/products/${product.id?c}/delete"
                                      method="post"
                                      onsubmit="return confirm('Are you sure you want to delete this product?');">

                                    <input type="hidden"
                                           name="${_csrf.parameterName}"
                                           value="${_csrf.token}">

                                    <button type="submit"
                                            class="delete-btn">

                                        Delete Product

                                    </button>

                                </form>

                            </div>

                        </div>

                    </article>

                </#list>

            <#else>

                <p>No products found. Add your first clothing listing to get started.</p>

            </#if>

        </section>

    </main>

    <script>

        const addButton = document.getElementById("showAddProduct");
        const closeButton = document.getElementById("closeAddProduct");
        const addSection = document.getElementById("addProductSection");

        addButton.addEventListener("click", function () {

            addSection.style.display = "block";

            addSection.scrollIntoView({
                behavior: "smooth"
            });

        });

        closeButton.addEventListener("click", function () {

            addSection.style.display = "none";

        });

    </script>

</body>

</html>