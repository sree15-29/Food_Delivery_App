<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Food App Register</title>



<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

#bgVideo {
    position: fixed;
    top: 0;
    left: 0;

    width: 100vw;
    height: 100vh;

    object-fit: cover;   /* BEST FOR FULL SCREEN */
    z-index: -1;

    filter: brightness(0.6); /* makes form readable */
}

.container {
    position: relative;
    z-index: 1;
}

body {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #ff5a5f, #ff9966);
}

/* Card */
.container {
    width: 420px;
    background: #fff;
    padding: 25px;
    border-radius: 18px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.25);
}

/* Title */
h2 {
    text-align: center;
    color: #ff5a5f;
    margin-bottom: 15px;
}

/* Labels */
label {
    display: block;
    margin-top: 10px;
    font-size: 13px;
    font-weight: bold;
}

/* Inputs */
input, textarea, select {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ddd;
    border-radius: 8px;
    outline: none;
    transition: 0.3s;
}

input:focus, textarea:focus, select:focus {
    border-color: #ff5a5f;
    box-shadow: 0 0 5px rgba(255,90,95,0.3);
}

/* Button */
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
}

/* Error */
.error {
    color: red;
    font-size: 12px;
}
</style>

</head>

<body>
<!-- BACKGROUND VIDEO -->
<video autoplay muted loop id="bgVideo">
    <source src="images/signin.mp4" type="video/mp4">
</video>

<div class="container">

    <h2>Create Account 🍔</h2>

    <!-- IMPORTANT: servlet mapping -->
    <form action="register" method="post" onsubmit="return validateForm()">

        <label>Full Name</label>
        <input type="text" id="name" name="name">
        <div class="error" id="nameErr"></div>

        <label>Username</label>
        <input type="text" id="username" name="username">

        <label>Password</label>
        <input type="password" id="password" name="password">
        <div class="error" id="passErr"></div>

        <label>Email</label>
        <input type="email" id="email" name="email">

        <label>Phone</label>
        <input type="text" id="phone" name="phonenumber">

        <label>Address</label>
        <textarea name="address" id="address"></textarea>

        <label>Role</label>
        <select name="role">
            <option value="USER">Customer</option>
            <option value="RESTAURANT ADMIN">Restaurant Admin</option>
            <option value="DELIVERY AGENT">Delivery Agent</option>
            <option value="SUPER ADMIN">Super Admin</option>
        </select>

        <button type="submit">Register</button>

    </form>

</div>

<script>

// 🔥 Simple validation like real apps
function validateForm() {

    let name = document.getElementById("name").value;
    let password = document.getElementById("password").value;

    let valid = true;

    document.getElementById("nameErr").innerText = "";
    document.getElementById("passErr").innerText = "";

    if (name.length < 3) {
        document.getElementById("nameErr").innerText = "Name must be at least 3 characters";
        valid = false;
    }

    if (password.length < 6) {
        document.getElementById("passErr").innerText = "Password must be at least 6 characters";
        valid = false;
    }

    if (valid) {
        alert("Registration Successful 🚀");
    }

    return valid;
}

</script>

</body>
</html>