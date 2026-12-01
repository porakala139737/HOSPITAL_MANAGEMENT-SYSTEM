
package com.college.hospital.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.college.hospital.entity.Patient;
import com.college.hospital.service.PatientService;

@Controller
@RequestMapping("/patients")
public class PatientController {

    @Autowired
    private PatientService patientService;

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") != null;
    }

    @GetMapping
    public String listPatients(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("patients", patientService.getAllPatients());
        return "patients";
    }

    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("patient", new Patient());
        return "patient-form";
    }

    @PostMapping("/save")
    public String savePatient(
            @ModelAttribute("patient") Patient patient,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        if (patient.getPatientId() == 0) {
            patientService.savePatient(patient);
        } else {
            patientService.updatePatient(patient);
        }

        return "redirect:/patients";
    }

    @GetMapping("/edit/{id}")
    public String editPatient(
            @PathVariable("id") int id,
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        Patient patient = patientService.getPatientById(id);

        if (patient == null) {
            return "redirect:/patients";
        }

        model.addAttribute("patient", patient);
        return "patient-form";
    }

    @GetMapping("/delete/{id}")
    public String deletePatient(
            @PathVariable("id") int id,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        patientService.deletePatient(id);
        return "redirect:/patients";
    }
}
