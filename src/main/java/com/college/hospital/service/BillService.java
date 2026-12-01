
package com.college.hospital.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.college.hospital.entity.Bill;
import com.college.hospital.repository.BillRepository;

@Service
public class BillService {

    @Autowired
    private BillRepository billRepository;

    public void saveBill(Bill bill) {
        billRepository.saveBill(bill);
    }

    public List<Bill> getAllBills() {
        return billRepository.getAllBills();
    }

    public Bill getBillById(int id) {
        return billRepository.getBillById(id);
    }

    public void updateBill(Bill bill) {
        billRepository.updateBill(bill);
    }

    public void deleteBill(int id) {
        billRepository.deleteBill(id);
    }
}
