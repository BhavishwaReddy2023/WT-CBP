package com.campusevent.models;

public class Registration {
    private int id;
    private int studentId;
    private int eventId;

    // Constructor
    public Registration(int id, int studentId, int eventId) {
        this.id = id;
        this.studentId = studentId;
        this.eventId = eventId;
    }

    public Registration() {
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public int getEventId() {
        return eventId;
    }

    public void setEventId(int eventId) {
        this.eventId = eventId;
    }
}
