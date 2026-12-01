
package com.college.hospital.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.college.hospital.entity.Doctor;
import com.college.hospital.service.DoctorService;

@Controller
@RequestMapping("/doctors")
public class DoctorController {

    @Autowired
    private DoctorService doctorService;

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") != null;
    }

    @GetMapping
    public String listDoctors(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("doctors", doctorService.getAllDoctors());
        return "doctors";
    }

    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("doctor", new Doctor());
        return "doctor-form";
    }

    @PostMapping("/save")
    public String saveDoctor(
            @ModelAttribute("doctor") Doctor doctor,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        if (doctor.getDoctorId() == 0) {
            doctorService.saveDoctor(doctor);
        } else {
            doctorService.updateDoctor(doctor);
        }

        return "redirect:/doctors";
    }

    @GetMapping("/edit/{id}")
    public String editDoctor(
            @PathVariable("id") int id,
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        Doctor doctor = doctorService.getDoctorById(id);

        if (doctor == null) {
            return "redirect:/doctors";
        }

        model.addAttribute("doctor", doctor);
        return "doctor-form";
    }

    @GetMapping("/delete/{id}")
    public String deleteDoctor(
            @PathVariable("id") int id,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        doctorService.deleteDoctor(id);
        return "redirect:/doctors";
    }
}
