<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | FIT DI$TRICT</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #151515;
            color: white;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
        }

        .login-container {
            width: 100%;
            max-width: 450px;
        }

        .brand {
            text-align: center;
            margin-bottom: 35px;
        }

        .brand h1 {
            font-size: 38px;
            font-weight: 900;
            letter-spacing: 1px;
            margin: 0;
        }

        .brand h1 span {
            color: #efc400;
        }

        .brand p {
            color: #aaaaaa;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 3px;
            margin-top: 12px;
        }

        .login-card {
            background: #222222;
            border: 1px solid #383838;
            border-radius: 15px;
            padding: 35px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
        }

        .page-label {
            color: #efc400;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        .login-card h2 {
            font-size: 30px;
            margin: 0 0 10px;
        }

        .description {
            color: #aaaaaa;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        label {
            display: block;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 10px;
        }

        input {
            width: 100%;
            padding: 15px;
            border: 1px solid #484848;
            background: #191919;
            color: white;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #efc400;
        }

        input::placeholder {
            color: #888888;
        }

        .password-container {
            position: relative;
        }

        .password-container input {
            padding-right: 75px;
        }

        .toggle-password {
            position: absolute;
            top: 50%;
            right: 12px;
            transform: translateY(-50%);
            border: none;
            background: none;
            color: #efc400;
            cursor: pointer;
            font-weight: bold;
        }

        .login-button {
            width: 100%;
            padding: 15px;
            background: #efc400;
            color: #151515;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .login-button:hover {
            background: #d8b000;
        }

        .error-message {
            background: #451a1a;
            color: #fca5a5;
            border: 1px solid #991b1b;
            padding: 13px;
            border-radius: 7px;
            margin-bottom: 22px;
            font-size: 14px;
        }

        .success-message {
            background: #153828;
            color: #86efac;
            border: 1px solid #166534;
            padding: 13px;
            border-radius: 7px;
            margin-bottom: 22px;
            font-size: 14px;
        }

        .register-section {
            border-top: 1px solid #383838;
            margin-top: 28px;
            padding-top: 22px;
            text-align: center;
            color: #aaaaaa;
            font-size: 14px;
        }

        .register-section a {
            color: #efc400;
            font-weight: bold;
            text-decoration: none;
        }

        .register-section a:hover {
            text-decoration: underline;
        }

        .footer {
            text-align: center;
            margin-top: 28px;
            color: #888888;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 25px;
            }

            .brand h1 {
                font-size: 32px;
            }
        }
    </style>

</head>

<body>

    <div class="login-container">

        <header class="brand">

            <h1>FIT <span>DI$TRICT</span></h1>

            <p>YOUR STYLE. YOUR DISTRICT.</p>

        </header>

        <main class="login-card">

            <p class="page-label">ACCOUNT ACCESS</p>

            <h2>Welcome Back</h2>

            <p class="description">
                Sign in to access your FIT DI$TRICT account.
            </p>

            <#if errorMessage??>

                <div class="error-message" role="alert">
                    ${errorMessage}
                </div>

            </#if>

            <#if successMessage??>

                <div class="success-message" role="status">
                    ${successMessage}
                </div>

            </#if>

            <form action="/login" method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <div class="form-group">

                    <label for="username">Username</label>

                    <input type="text"
                           id="username"
                           name="username"
                           placeholder="Enter your username"
                           autocomplete="username"
                           required>

                </div>

                <div class="form-group">

                    <label for="password">Password</label>

                    <div class="password-container">

                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Enter your password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="toggle-password"
                                id="togglePassword"
                                aria-controls="password"
                                aria-pressed="false">
                            Show
                        </button>

                    </div>

                </div>

                <button type="submit" class="login-button">

                    Sign In

                </button>

            </form>

            <div class="register-section">

                New customer?

                <a href="/customers/register">
                    Create a customer profile
                </a>

            </div>

        </main>

        <footer class="footer">

            &copy; 2026 FIT DI$TRICT. All rights reserved.

        </footer>

    </div>

    <script>

        const passwordInput =
            document.getElementById("password");

        const togglePassword =
            document.getElementById("togglePassword");

        togglePassword.addEventListener("click", function () {

            const isHidden =
                passwordInput.type === "password";

            passwordInput.type =
                isHidden ? "text" : "password";

            togglePassword.textContent =
                isHidden ? "Hide" : "Show";

            togglePassword.setAttribute(
                "aria-pressed",
                String(isHidden)
            );

        });

    </script>

</body>

</html>