
package com.college.hospital.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.college.hospital.entity.Appointment;
import com.college.hospital.service.AppointmentService;
import com.college.hospital.service.PatientService;
import com.college.hospital.service.DoctorService;

@Controller
@RequestMapping("/appointments")
public class AppointmentController {

    @Autowired
    private AppointmentService appointmentService;

    @Autowired
    private PatientService patientService;

    @Autowired
    private DoctorService doctorService;

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") != null;
    }

    @GetMapping
    public String listAppointments(
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute(
            "appointments",
            appointmentService.getAllAppointments()
        );

        return "appointments";
    }

    @GetMapping("/add")
    public String showAddForm(
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("appointment", new Appointment());
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());

        return "appointment-form";
    }

    @PostMapping("/save")
    public String saveAppointment(
            @ModelAttribute("appointment") Appointment appointment,
            @RequestParam("patient.patientId") int patientId,
            @RequestParam("doctor.doctorId") int doctorId,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        appointment.setPatient(patientService.getPatientById(patientId));
        appointment.setDoctor(doctorService.getDoctorById(doctorId));

        if (appointment.getAppointmentId() == 0) {
            appointmentService.saveAppointment(appointment);
        } else {
            appointmentService.updateAppointment(appointment);
        }

        return "redirect:/appointments";
    }

    @GetMapping("/edit/{id}")
    public String editAppointment(
            @PathVariable("id") int id,
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        Appointment appointment =
            appointmentService.getAppointmentById(id);

        if (appointment == null) {
            return "redirect:/appointments";
        }

        model.addAttribute("appointment", appointment);
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());

        return "appointment-form";
    }

    @GetMapping("/delete/{id}")
    public String deleteAppointment(
            @PathVariable("id") int id,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        appointmentService.deleteAppointment(id);
        return "redirect:/appointments";
    }
}
