<%@ page session="true" %>
<header>
<style>
/* Existing styles (unchanged) */
.dropdown {
  position: relative;
  display: inline-block;
}

.dropdown-content {
  display: none;
  position: absolute;
  background-color: #333;
  min-width: 160px;
  box-shadow: 0px 8px 16px rgba(0,0,0,0.2);
  z-index: 1;
  border-radius: 8px;
}

.dropdown-content a {
  color: #fff;
  padding: 12px 16px;
  display: block;
  text-align: left;
  transition: background 0.3s;
}

.dropdown-content a:hover {
  background-color: #444;
}

.dropdown:hover .dropdown-content {
  display: block;
}

.dropdown a {
  cursor: pointer;
}
</style>

<h1>CabGo</h1>
<nav>
  <a href="Home.jsp">Home</a>
  <a href="index.jsp">Book</a>
  <a href="Services.jsp">Services</a>
  <a href="driver_registration.jsp">Drivers</a>
  <a href="Contact.jsp">Contact</a>

  
  <%
    String user = (String) session.getAttribute("user"); 
  if (user != null) {
  %>
    <a href="logout.jsp">Logout</a>
    <span style="color:white; margin-left:10px;">Welcome, <%= user %>!</span>
  <%
    } else {
  %>
    <div class="dropdown">
      <a href="#">Login</a>
      <div class="dropdown-content">
        <a href="login.jsp">User Login</a>
        <a href="driverlogin.jsp">Driver Login</a>
        <a href="Adminlogin.jsp">Admin Login</a>
      </div>
    </div>
  <%
    }
  %>
  
  
  
  
</nav>
</header>
x	