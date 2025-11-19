package com.onlineexam.model;
public class Exam {
    private int id;
    private String title;
    private int durationMinutes;
    public Exam() {}
    public Exam(int id, String title, int durationMinutes) {
        this.id = id; this.title = title; this.durationMinutes = durationMinutes;
    }
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public int getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(int durationMinutes) { this.durationMinutes = durationMinutes; }
}
