
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctor Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            padding: 25px;
        }

        h2 {
            color: #167d9a;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #167d9a;
            color: white;
        }

        .btn {
            display: inline-block;
            padding: 10px 15px;
            background: #167d9a;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-bottom: 15px;
        }

        .action {
            color: #167d9a;
            margin-right: 8px;
        }
    </style>
</head>
<body>

<h2>Doctor Management</h2>

<a class="btn" href="${pageContext.request.contextPath}/dashboard">
    Back to Dashboard
</a>

<a class="btn" href="${pageContext.request.contextPath}/doctors/add">
    + Add Doctor
</a>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Specialization</th>
        <th>Phone</th>
        <th>Email</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="doctor" items="${doctors}">
        <tr>
            <td>${doctor.doctorId}</td>
            <td><c:out value="${doctor.name}"/></td>
            <td><c:out value="${doctor.specialization}"/></td>
            <td><c:out value="${doctor.phone}"/></td>
            <td><c:out value="${doctor.email}"/></td>
            <td>
                <a class="action"
                   href="${pageContext.request.contextPath}/doctors/edit/${doctor.doctorId}">
                    Edit
                </a>

                <a class="action"
                   href="${pageContext.request.contextPath}/doctors/delete/${doctor.doctorId}"
                   onclick="return confirm('Are you sure you want to delete this doctor?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
