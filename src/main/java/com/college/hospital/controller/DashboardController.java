
package com.college.hospital.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.college.hospital.service.PatientService;
import com.college.hospital.service.DoctorService;
import com.college.hospital.service.AppointmentService;
import com.college.hospital.service.BillService;

@Controller
public class DashboardController {

    @Autowired
    private PatientService patientService;

    @Autowired
    private DoctorService doctorService;

    @Autowired
    private AppointmentService appointmentService;

    @Autowired
    private BillService billService;

    @GetMapping("/dashboard")
    public String showDashboard(
            HttpSession session, Model model) {

        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/";
        }

        model.addAttribute(
            "patientCount",
            patientService.getAllPatients().size()
        );

        model.addAttribute(
            "doctorCount",
            doctorService.getAllDoctors().size()
        );

        model.addAttribute(
            "appointmentCount",
            appointmentService.getAllAppointments().size()
        );

        model.addAttribute(
            "billCount",
            billService.getAllBills().size()
        );

        return "dashboard";
    }
}
