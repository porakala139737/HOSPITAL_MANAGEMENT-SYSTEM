
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Management</title>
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

<h2>Patient Management</h2>

<a class="btn" href="${pageContext.request.contextPath}/dashboard">
    Back to Dashboard
</a>

<a class="btn" href="${pageContext.request.contextPath}/patients/add">
    + Add Patient
</a>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Age</th>
        <th>Gender</th>
        <th>Phone</th>
        <th>Address</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="patient" items="${patients}">
        <tr>
            <td>${patient.patientId}</td>
            <td><c:out value="${patient.name}"/></td>
            <td>${patient.age}</td>
            <td><c:out value="${patient.gender}"/></td>
            <td><c:out value="${patient.phone}"/></td>
            <td><c:out value="${patient.address}"/></td>
            <td>
                <a class="action"
                   href="${pageContext.request.contextPath}/patients/edit/${patient.patientId}">
                    Edit
                </a>

                <a class="action"
                   href="${pageContext.request.contextPath}/patients/delete/${patient.patientId}"
                   onclick="return confirm('Are you sure you want to delete this patient?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
