
package com.college.hospital.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.college.hospital.entity.Bill;

@Repository
@Transactional
public class BillRepository {

    @Autowired
    private SessionFactory sessionFactory;

    public void saveBill(Bill bill) {
        Session session = sessionFactory.getCurrentSession();
        session.persist(bill);
    }

    public List<Bill> getAllBills() {
        Session session = sessionFactory.getCurrentSession();

        return session.createQuery(
            "FROM Bill", Bill.class
        ).getResultList();
    }

    public Bill getBillById(int id) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Bill.class, id);
    }

    public void updateBill(Bill bill) {
        Session session = sessionFactory.getCurrentSession();
        session.merge(bill);
    }

    public void deleteBill(int id) {
        Session session = sessionFactory.getCurrentSession();
        Bill bill = session.get(Bill.class, id);

        if (bill != null) {
            session.remove(bill);
        }
    }
}
