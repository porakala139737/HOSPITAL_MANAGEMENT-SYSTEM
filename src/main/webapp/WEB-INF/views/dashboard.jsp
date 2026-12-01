
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hospital Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f1f5f9;
        }

        header {
            background: #167d9a;
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .container {
            padding: 30px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .card {
            background: white;
            padding: 25px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        .card h2 {
            color: #167d9a;
            font-size: 32px;
        }

        .menu a {
            display: inline-block;
            background: #167d9a;
            color: white;
            padding: 13px 20px;
            margin: 10px 8px 0 0;
            text-decoration: none;
            border-radius: 6px;
        }

        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>

<header>
    <h2>Hospital Management System</h2>
    <a class="logout"
       href="${pageContext.request.contextPath}/logout">Logout</a>
</header>

<div class="container">
    <h2>Admin Dashboard</h2>
    <p>Welcome to Hospital Management System</p>

    <div class="cards">
        <div class="card">
            <h3>Total Patients</h3>
            <h2>${patientCount}</h2>
        </div>

        <div class="card">
            <h3>Total Doctors</h3>
            <h2>${doctorCount}</h2>
        </div>

        <div class="card">
            <h3>Total Appointments</h3>
            <h2>${appointmentCount}</h2>
        </div>

        <div class="card">
            <h3>Total Bills</h3>
            <h2>${billCount}</h2>
        </div>
    </div>

    <h2>Manage Hospital</h2>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/patients">Patients</a>
        <a href="${pageContext.request.contextPath}/doctors">Doctors</a>
        <a href="${pageContext.request.contextPath}/appointments">Appointments</a>
        <a href="${pageContext.request.contextPath}/bills">Bills</a>
    </div>
</div>

</body>
</html>
