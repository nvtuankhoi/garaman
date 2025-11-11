<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            padding: 40px;
            max-width: 400px;
            width: 100%;
        }
        .login-title {
            color: #667eea;
            font-weight: bold;
            margin-bottom: 30px;
            text-align: center;
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px;
            font-weight: 600;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2 class="login-title">🚗 GARAMAN</h2>
        <h5 class="text-center mb-4">Đăng nhập hệ thống</h5>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/login" id="loginForm">
            <div class="mb-3">
                <label for="username" class="form-label">Tên đăng nhập</label>
                <input type="text" class="form-control" id="username" name="username"
                       value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                       required>
                <div class="invalid-feedback">Vui lòng nhập tên đăng nhập!</div>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Mật khẩu</label>
                <input type="password" class="form-control" id="password" name="password" required>
                <div class="invalid-feedback">Vui lòng nhập mật khẩu!</div>
            </div>

            <button type="submit" class="btn btn-primary btn-login w-100">Đăng nhập</button>
        </form>

        <div class="text-center mt-4 text-muted">
            <small>Hệ thống quản lý gara ô tô</small>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Validation phía client
        (function() {
            'use strict';
            const form = document.getElementById('loginForm');

            form.addEventListener('submit', function(event) {
                const username = document.getElementById('username').value.trim();
                const password = document.getElementById('password').value.trim();

                if (!username || !password) {
                    event.preventDefault();
                    event.stopPropagation();

                    if (!username) {
                        document.getElementById('username').classList.add('is-invalid');
                    }
                    if (!password) {
                        document.getElementById('password').classList.add('is-invalid');
                    }
                }

                form.classList.add('was-validated');
            }, false);

            // Remove invalid class on input
            document.getElementById('username').addEventListener('input', function() {
                this.classList.remove('is-invalid');
            });
            document.getElementById('password').addEventListener('input', function() {
                this.classList.remove('is-invalid');
            });
        })();
    </script>
</body>
</html>

