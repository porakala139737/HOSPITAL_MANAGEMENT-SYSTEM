
package com.college.hospital.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.college.hospital.entity.Doctor;

@Repository
@Transactional
public class DoctorRepository {

    @Autowired
    private SessionFactory sessionFactory;

    public void saveDoctor(Doctor doctor) {
        Session session = sessionFactory.getCurrentSession();
        session.persist(doctor);
    }

    public List<Doctor> getAllDoctors() {
        Session session = sessionFactory.getCurrentSession();

        return session.createQuery(
            "FROM Doctor", Doctor.class
        ).getResultList();
    }

    public Doctor getDoctorById(int id) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Doctor.class, id);
    }

    public void updateDoctor(Doctor doctor) {
        Session session = sessionFactory.getCurrentSession();
        session.merge(doctor);
    }

    public void deleteDoctor(int id) {
        Session session = sessionFactory.getCurrentSession();
        Doctor doctor = session.get(Doctor.class, id);

        if (doctor != null) {
            session.remove(doctor);
        }
    }
}
