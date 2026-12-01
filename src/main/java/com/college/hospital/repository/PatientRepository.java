
package com.college.hospital.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.college.hospital.entity.Patient;

@Repository
@Transactional
public class PatientRepository {

    @Autowired
    private SessionFactory sessionFactory;

    public void savePatient(Patient patient) {
        Session session = sessionFactory.getCurrentSession();
        session.persist(patient);
    }

    public List<Patient> getAllPatients() {
        Session session = sessionFactory.getCurrentSession();

        return session.createQuery(
            "FROM Patient", Patient.class
        ).getResultList();
    }

    public Patient getPatientById(int id) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Patient.class, id);
    }

    public void updatePatient(Patient patient) {
        Session session = sessionFactory.getCurrentSession();
        session.merge(patient);
    }

    public void deletePatient(int id) {
        Session session = sessionFactory.getCurrentSession();
        Patient patient = session.get(Patient.class, id);

        if (patient != null) {
            session.remove(patient);
        }
    }
}
