package src.Schedule_management.model;

public class Schedule {
    private int scheduleId;
    private String trainId;
    private String routeFrom;
    private String routeTo;
    private String departureTime;
    private String arrivalTime;
    private String frequency; // Changed 'days' to 'frequency' to represent the schedule frequency
    private int availableSeats; // Total number of available seats

    // Getters and setters for scheduleId
    public int getScheduleId() { return scheduleId; }
    public void setScheduleId(int scheduleId) { this.scheduleId = scheduleId; }

    // Getters and setters for trainId
    public String getTrainId() { return trainId; }
    public void setTrainId(String trainId) { this.trainId = trainId; }

    // Getters and setters for routeFrom
    public String getRouteFrom() { return routeFrom; }
    public void setRouteFrom(String routeFrom) { this.routeFrom = routeFrom; }

    // Getters and setters for routeTo
    public String getRouteTo() { return routeTo; }
    public void setRouteTo(String routeTo) { this.routeTo = routeTo; }

    // Getters and setters for departureTime
    public String getDepartureTime() { return departureTime; }
    public void setDepartureTime(String departureTime) { this.departureTime = departureTime; }

    // Getters and setters for arrivalTime
    public String getArrivalTime() { return arrivalTime; }
    public void setArrivalTime(String arrivalTime) { this.arrivalTime = arrivalTime; }

    // Getters and setters for frequency
    public String getFrequency() { return frequency; }
    public void setFrequency(String frequency) { this.frequency = frequency; }

    // Getters and setters for availableSeats
    public int getAvailableSeats() { return availableSeats; }
    public void setAvailableSeats(int availableSeats) { this.availableSeats = availableSeats; }
}
