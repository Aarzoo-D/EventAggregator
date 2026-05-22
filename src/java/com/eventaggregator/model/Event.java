package com.eventaggregator.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Event {
    private int id;
    private String title;
    private String category;
    private Date date;
    private String description;
    
    // New Advanced Fields
    private java.sql.Time time;
    private String location;
    private String eligibility;
    private java.sql.Date lastDate;
    private int seats;
    private String mode;
    private String prize;
    
    private int createdBy;
    private Timestamp createdAt;
    
    // UI Helpers
    private boolean isBookmarked;
    private boolean isRegistered;
    private int totalRegistrations;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public java.sql.Time getTime() { return time; }
    public void setTime(java.sql.Time time) { this.time = time; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getEligibility() { return eligibility; }
    public void setEligibility(String eligibility) { this.eligibility = eligibility; }
    public java.sql.Date getLastDate() { return lastDate; }
    public void setLastDate(java.sql.Date lastDate) { this.lastDate = lastDate; }
    public int getSeats() { return seats; }
    public void setSeats(int seats) { this.seats = seats; }
    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }
    public String getPrize() { return prize; }
    public void setPrize(String prize) { this.prize = prize; }
    
    public int getCreatedBy() { return createdBy; }
    public void setCreatedBy(int createdBy) { this.createdBy = createdBy; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public boolean isBookmarked() { return isBookmarked; }
    public void setBookmarked(boolean bookmarked) { isBookmarked = bookmarked; }
    public boolean isRegistered() { return isRegistered; }
    public void setRegistered(boolean registered) { isRegistered = registered; }
    
    public int getTotalRegistrations() { return totalRegistrations; }
    public void setTotalRegistrations(int totalRegistrations) { this.totalRegistrations = totalRegistrations; }
}
