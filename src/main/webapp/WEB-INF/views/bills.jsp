
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Bill Management</title>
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

<h2>Bill Management</h2>

<a class="btn" href="${pageContext.request.contextPath}/dashboard">
    Back to Dashboard
</a>

<a class="btn" href="${pageContext.request.contextPath}/bills/add">
    + Generate Bill
</a>

<table>
    <tr>
        <th>Bill ID</th>
        <th>Appointment ID</th>
        <th>Patient Name</th>
        <th>Amount</th>
        <th>Payment Status</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="bill" items="${bills}">
        <tr>
            <td>${bill.billId}</td>
            <td>${bill.appointment.appointmentId}</td>
            <td><c:out value="${bill.appointment.patient.name}"/></td>
            <td>${bill.amount}</td>
            <td><c:out value="${bill.paymentStatus}"/></td>
            <td>
                <a class="action"
                   href="${pageContext.request.contextPath}/bills/edit/${bill.billId}">
                    Edit
                </a>

                <a class="action"
                   href="${pageContext.request.contextPath}/bills/delete/${bill.billId}"
                   onclick="return confirm('Delete this bill?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
