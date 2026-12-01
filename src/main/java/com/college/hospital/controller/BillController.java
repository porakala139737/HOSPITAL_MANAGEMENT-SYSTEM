
package com.college.hospital.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.college.hospital.entity.Bill;
import com.college.hospital.entity.Appointment;
import com.college.hospital.service.BillService;
import com.college.hospital.service.AppointmentService;

@Controller
@RequestMapping("/bills")
public class BillController {

    @Autowired
    private BillService billService;

    @Autowired
    private AppointmentService appointmentService;

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") != null;
    }

    @GetMapping
    public String listBills(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("bills", billService.getAllBills());
        return "bills";
    }

    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        model.addAttribute("bill", new Bill());
        model.addAttribute(
            "appointments",
            appointmentService.getAllAppointments()
        );

        return "bill-form";
    }

    @PostMapping("/save")
    public String saveBill(
            @ModelAttribute("bill") Bill bill,
            @RequestParam("appointment.appointmentId") int appointmentId,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        Appointment appointment =
            appointmentService.getAppointmentById(appointmentId);

        if (appointment == null) {
            return "redirect:/bills/add";
        }

        bill.setAppointment(appointment);

        if (bill.getBillId() == 0) {
            billService.saveBill(bill);
        } else {
            billService.updateBill(bill);
        }

        return "redirect:/bills";
    }

    @GetMapping("/edit/{id}")
    public String editBill(
            @PathVariable("id") int id,
            HttpSession session, Model model) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        Bill bill = billService.getBillById(id);

        if (bill == null) {
            return "redirect:/bills";
        }

        model.addAttribute("bill", bill);
        model.addAttribute(
            "appointments",
            appointmentService.getAllAppointments()
        );

        return "bill-form";
    }

    @GetMapping("/delete/{id}")
    public String deleteBill(
            @PathVariable("id") int id,
            HttpSession session) {

        if (!isLoggedIn(session)) {
            return "redirect:/";
        }

        billService.deleteBill(id);
        return "redirect:/bills";
    }
}
