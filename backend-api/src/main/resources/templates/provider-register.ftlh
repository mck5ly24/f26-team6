<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Registration | FIT DI$TRICT</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f4f4f4;
            font-family: Arial, sans-serif;
            color: #141414;
        }

        header {
            background: #141414;
            color: white;
            padding: 25px 40px;
            border-bottom: 4px solid #efc400;
        }

        header h2 {
            margin: 0;
        }

        header span {
            color: #efc400;
        }

        main {
            max-width: 750px;
            margin: 40px auto;
            padding: 20px;
        }

        .page-label {
            color: #967b00;
            letter-spacing: 2px;
            font-size: 13px;
            font-weight: bold;
        }

        .card {
            background: white;
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 30px;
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
            width: 100%;
            background: #efc400;
            border: none;
            padding: 15px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 25px;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 15px;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<header>
    <h2>FIT <span>DI$TRICT</span></h2>
    <p>Provider Portal</p>
</header>

<main>

    <p class="page-label">JOIN FIT DI$TRICT</p>

    <h1>Create Your Provider Profile</h1>

    <p>Register your clothing business and start 
       managing your product listings.</p>

    <section class="card">

        <#if errorMessage??>
            <div class="error" role="alert">
                ${errorMessage}
            </div>
        </#if>

        <form action="/provider/register" method="post">

            <#if _csrf??>
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">
            </#if>

            <label for="businessName">Business Name</label>
            <input type="text"
                   id="businessName"
                   name="businessName"
                   required>

            <label for="contactName">Contact Name</label>
            <input type="text"
                   id="contactName"
                   name="contactName"
                   required>

            <label for="email">Email Address</label>
            <input type="email"
                   id="email"
                   value="${providerEmail}"
                   readonly>

            <label for="phone">Phone Number</label>
            <input type="tel"
                   id="phone"
                   name="phone">

            <label for="description">Business Description</label>
            <textarea id="description"
                      name="description"></textarea>

            <button type="submit">
                Create Provider Profile
            </button>

        </form>

    </section>

</main>

</body>
</html>