package com.campusevent.models;

public class Event {
    private int eventId;
    private String title;
    private String description;
    private String date;
    private int createdBy; // User ID of admin who created it

    // Constructor
    public Event(int eventId, String title, String description, String date, int createdBy) {
        this.eventId = eventId;
        this.title = title;
        this.description = description;
        this.date = date;
        this.createdBy = createdBy;
    }

    public Event() {
    }

    // Getters and Setters
    public int getEventId() {
        return eventId;
    }

    public void setEventId(int eventId) {
        this.eventId = eventId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public int getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(int createdBy) {
        this.createdBy = createdBy;
    }
}
