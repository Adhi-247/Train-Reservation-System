package src.Booking.model;

import java.sql.Date;

public class Booking {

    private String passengerEmail;
    private int scheduleId;
    private int seatNumber;
    private Date bookingDate;
    private int bookingId; // Add this

    // Default constructor (required for object creation)
    public Booking() {
    }

    // Parameterized constructor
    public Booking(String passengerEmail, int scheduleId, int seatNumber, Date bookingDate) {
        this.passengerEmail = passengerEmail;
        this.scheduleId = scheduleId;
        this.seatNumber = seatNumber;
        this.bookingDate = bookingDate;
    }

    // Getters and setters
    public String getPassengerEmail() {
        return passengerEmail;
    }

    public void setPassengerEmail(String passengerEmail) {
        this.passengerEmail = passengerEmail;
    }

    public int getScheduleId() {
        return scheduleId;
    }

    public void setScheduleId(int scheduleId) {
        this.scheduleId = scheduleId;
    }

    public int getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(int seatNumber) {
        this.seatNumber = seatNumber;
    }

    public Date getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(Date bookingDate) {
        this.bookingDate = bookingDate;
    }
    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }
}
