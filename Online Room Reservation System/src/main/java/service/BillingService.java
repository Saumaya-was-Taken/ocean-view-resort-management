package service;

import model.Reservation;
import java.time.temporal.ChronoUnit;

public class BillingService {
    public double calculateTotal(Reservation res) {
        long nights = ChronoUnit.DAYS.between(res.getCheckIn(), res.getCheckOut());
        if (nights <= 0) nights = 1; // Minimum charge for 1 night

        double rate = switch (res.getRoomType()) {
            case "Single" -> 100.00;
            case "Double" -> 150.00;
            case "Suite" -> 300.00;
            default -> 50.00;
        };
        return nights * rate;
    }
}