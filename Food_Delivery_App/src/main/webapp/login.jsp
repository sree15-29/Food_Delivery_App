<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Food App Login</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

/* BACKGROUND IMAGE FIXED */
body {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;

    background: url('https://i.pinimg.com/736x/dc/f5/78/dcf57802a7e656eae418bdc2d8a809ed.jpg');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;

    position: relative;
}

/* DARK OVERLAY (IMPORTANT FOR READABILITY) */
body::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.55);
}

/* LOGIN CARD */
.container {
    width: 380px;
    background: rgba(255,255,255,0.95);
    padding: 30px;
    border-radius: 18px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.3);
    animation: fadeIn 0.5s ease;

    position: relative;
    z-index: 1;
}

@keyframes fadeIn {
    from {opacity: 0; transform: translateY(20px);}
    to {opacity: 1; transform: translateY(0);}
}

h2 {
    text-align: center;
    color: #ff5a5f;
    margin-bottom: 20px;
}

label {
    font-size: 13px;
    font-weight: bold;
    display: block;
    margin-top: 10px;
}

input {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border-radius: 8px;
    border: 1px solid #ddd;
    outline: none;
    transition: 0.3s;
}

input:focus {
    border-color: #ff5a5f;
    box-shadow: 0 0 5px rgba(255,90,95,0.3);
}

/* BUTTON */
button {
    width: 100%;
    margin-top: 15px;
    padding: 12px;
    background: #ff5a5f;
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #e0484d;
    transform: scale(1.02);
}

/* ERROR */
.error {
    color: red;
    font-size: 12px;
    margin-top: 5px;
    text-align: center;
}

/* LINK */
a {
    display: block;
    text-align: center;
    margin-top: 10px;
    color: #ff5a5f;
    text-decoration: none;
    font-weight: bold;
}
</style>

</head>

<body>

<div class="container">

    <h2>Login 🔐</h2>

    <form action="login" method="post" onsubmit="return validateLogin()">

        <label>Email</label>
        <input type="email" id="email" name="email">

        <label>Password</label>
        <input type="password" id="password" name="password">

        <div class="error" id="errorMsg"></div>

        <button type="submit">Login</button>

    </form>

    <a href="register.jsp">Create new account</a>

</div>

<script>

function validateLogin() {

    let email = document.getElementById("email").value;
    let password = document.getElementById("password").value;
    let error = document.getElementById("errorMsg");

    error.innerText = "";

    if (email === "" || password === "") {
        error.innerText = "All fields are required!";
        return false;
    }

    if (!email.includes("@")) {
        error.innerText = "Enter valid email!";
        return false;
    }

    if (password.length < 6) {
        error.innerText = "Password must be at least 6 characters!";
        return false;
    }

    return true;
}

</script>

</body>
</html>