<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    nav {
        position: fixed;
        top: 0;
        width: 100%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 50px;
        background: rgba(0, 0, 0, 0.5); /* Transparent black */
        color: #fff;
        z-index: 1000;
    }

    nav .logo {
        font-size: 22px;
        font-weight: bold;
       
    }

    nav ul {
        list-style: none;
        display: flex;
        margin: 0;
        padding: 0;
    }

    nav ul li {
        position: relative;
        margin: 0 15px;
    }

    nav ul li a {
        color: white;
        text-decoration: none;
        font-size: 16px;
        padding: 8px 12px;
        display: block;
        transition: color 0.3s;
    }

    nav ul li a:hover {
        color: #f7c30f;
    }

    /* Dropdown */
    nav ul li ul {
        position: absolute;
        top: 40px;
        left: 0;
        background: rgba(0, 0, 0, 0.8);
        padding: 10px 0;
        list-style: none;
        display: none;
        min-width: 160px;
    }

    nav ul li ul li {
        margin: 0;
    }

    nav ul li ul li a {
        padding: 10px 15px;
        font-size: 15px;
        color: white;
    }

    nav ul li ul li a:hover {
        background: #f7c30f;
        color: black;
    }

    nav ul li:hover ul {
        display: block;
    }
</style>

<nav>
    <div class="logo">🌿 Jungle Safari</div>
    <ul>
        <li><a href="index.jsp">Home</a></li>
        <li><a href="About.jsp">About Us</a></li>
        <li><a href="packageList.jsp">National Park & Safari</a></li>
        <li><a href="packages.jsp">Packages</a></li>
        <li><a href="contact.jsp">Contact</a></li>
        <!-- Book My Safari with dropdown -->
        <li>
            <a href="index.jsp">Book My Safari ▾</a>
            <ul>
               <!--   <li><a href="register.jsp">Registration</a></li>-->
               <!--  <li><a href="Login.jsp">Login</a></li>-->
              <!--   <li><a href="Logout.jsp">Logout</a></li>-->
              <li><a href="adminLogin.jsp">adminLogin</a></li>
              <li><a href="Login.jsp">UseLogin</a></li>
            </ul>
        </li>
    </ul>
</nav>
