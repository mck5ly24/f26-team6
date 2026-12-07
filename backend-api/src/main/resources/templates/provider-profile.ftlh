<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | FIT DI$TRICT</title>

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

        label {
            display: block;
            font-weight: bold;
            margin: 20px 0 8px;
        }

        input, textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font: inherit;
        }

        input[readonly] {
            background: #eee;
        }

        textarea {
            min-height: 120px;
            resize: vertical;
        }

        button {
            background: #efc400;
            border: none;
            padding: 14px 24px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 14px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 14px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .danger-zone {
            border: 1px solid #dc2626;
        }

        .danger-zone h2 {
            color: #b91c1c;
        }

        .danger-zone p {
            color: #666;
            line-height: 1.6;
        }

        .delete-button {
            background: #b91c1c;
            color: white;
        }

        .delete-button:hover {
            background: #991b1b;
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
        <a href="/provider/profile" class="active">My Profile</a>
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

    <h1>My Profile</h1>

    <p>Manage your clothing brand and business information.</p>

    <section class="card">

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

        <p class="page-label">YOUR BUSINESS</p>

        <h2>Business Information</h2>

        <form action="/provider/profile" method="post">

            <#if _csrf??>
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">
            </#if>

            <label for="businessName">Business Name</label>
            <input type="text"
                   id="businessName"
                   name="businessName"
                   value="${provider.businessName!''}"
                   required>

            <label for="contactName">Contact Name</label>
            <input type="text"
                   id="contactName"
                   name="contactName"
                   value="${provider.contactName!''}"
                   required>

            <label for="email">Email Address</label>
            <input type="email"
                   id="email"
                   value="${provider.email!''}"
                   readonly>

            <label for="phone">Phone Number</label>
            <input type="tel"
                   id="phone"
                   name="phone"
                   value="${provider.phone!''}">

            <label for="description">Business Description</label>
            <textarea id="description"
                      name="description">${provider.description!''}</textarea>

            <button type="submit">Save Profile</button>

        </form>

    </section>

    <section class="card danger-zone">

        <h2>Delete Provider Profile</h2>

        <p>
            Permanently remove your provider profile from
            FIT DI$TRICT. Your profile cannot be deleted
            while associated products or subscriptions exist.
        </p>

        <p>
            <strong>This action cannot be undone.</strong>
        </p>

        <form action="/provider/profile/delete"
              method="post"
              onsubmit="return confirm('Are you sure you want to delete your provider profile?');">

            <#if _csrf??>
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">
            </#if>

            <label for="confirmation">
                Type DELETE to confirm
            </label>

            <input type="text"
                   id="confirmation"
                   name="confirmation"
                   placeholder="DELETE"
                   autocomplete="off"
                   required>

            <button type="submit" class="delete-button">
                Delete Provider Profile
            </button>

        </form>

    </section>

</main>

</body>
</html>