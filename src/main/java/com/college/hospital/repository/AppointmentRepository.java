
package com.college.hospital.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.college.hospital.entity.Appointment;

@Repository
@Transactional
public class AppointmentRepository {

    @Autowired
    private SessionFactory sessionFactory;

    public void saveAppointment(Appointment appointment) {
        Session session = sessionFactory.getCurrentSession();
        session.persist(appointment);
    }

    public List<Appointment> getAllAppointments() {
        Session session = sessionFactory.getCurrentSession();

        return session.createQuery(
            "FROM Appointment", Appointment.class
        ).getResultList();
    }

    public Appointment getAppointmentById(int id) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Appointment.class, id);
    }

    public void updateAppointment(Appointment appointment) {
        Session session = sessionFactory.getCurrentSession();
        session.merge(appointment);
    }

    public void deleteAppointment(int id) {
        Session session = sessionFactory.getCurrentSession();
        Appointment appointment =
            session.get(Appointment.class, id);

        if (appointment != null) {
            session.remove(appointment);
        }
    }
}
