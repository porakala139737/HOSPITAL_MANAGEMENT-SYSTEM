
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf2f8;
            padding: 30px;
        }

        .form-box {
            background: white;
            max-width: 450px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #167d9a;
        }

        label {
            display: block;
            margin-top: 12px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #167d9a;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #167d9a;
        }
    </style>
</head>
<body>

<div class="form-box">

    <h2>Book Appointment</h2>

    <form action="${pageContext.request.contextPath}/appointments/save"
          method="post">

        <input type="hidden" name="appointmentId"
               value="${appointment.appointmentId}">

        <label>Select Patient</label>
        <select name="patient.patientId" required>
            <option value="">Select Patient</option>
            <c:forEach var="patient" items="${patients}">
                <option value="${patient.patientId}"
                    ${appointment.patient.patientId == patient.patientId ? 'selected' : ''}>
                    <c:out value="${patient.name}"/>
                </option>
            </c:forEach>
        </select>

        <label>Select Doctor</label>
        <select name="doctor.doctorId" required>
            <option value="">Select Doctor</option>
            <c:forEach var="doctor" items="${doctors}">
                <option value="${doctor.doctorId}"
                    ${appointment.doctor.doctorId == doctor.doctorId ? 'selected' : ''}>
                    <c:out value="${doctor.name}"/>
                </option>
            </c:forEach>
        </select>

        <label>Appointment Date and Time</label>
        <input type="datetime-local"
               name="appointmentDate"
               value="${appointment.appointmentDate}"
               required>

        <label>Status</label>
        <select name="status">
            <option value="Scheduled">Scheduled</option>
            <option value="Completed">Completed</option>
            <option value="Cancelled">Cancelled</option>
        </select>

        <button type="submit">Save Appointment</button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/appointments">
        Back to Appointments
    </a>

</div>

</body>
</html>
