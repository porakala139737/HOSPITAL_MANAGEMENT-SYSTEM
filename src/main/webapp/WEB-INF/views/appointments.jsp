
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointment Management</title>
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

<h2>Appointment Management</h2>

<a class="btn" href="${pageContext.request.contextPath}/dashboard">
    Back to Dashboard
</a>

<a class="btn" href="${pageContext.request.contextPath}/appointments/add">
    + Add Appointment
</a>

<table>
    <tr>
        <th>ID</th>
        <th>Patient Name</th>
        <th>Doctor Name</th>
        <th>Appointment Date</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="appointment" items="${appointments}">
        <tr>
            <td>${appointment.appointmentId}</td>
            <td><c:out value="${appointment.patient.name}"/></td>
            <td><c:out value="${appointment.doctor.name}"/></td>
            <td>${appointment.appointmentDate}</td>
            <td><c:out value="${appointment.status}"/></td>
            <td>
                <a class="action"
                   href="${pageContext.request.contextPath}/appointments/edit/${appointment.appointmentId}">
                    Edit
                </a>

                <a class="action"
                   href="${pageContext.request.contextPath}/appointments/delete/${appointment.appointmentId}"
                   onclick="return confirm('Delete this appointment?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
