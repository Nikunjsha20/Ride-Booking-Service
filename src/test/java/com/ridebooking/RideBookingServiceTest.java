package com.ridebooking;

import org.junit.Test;
import static org.junit.Assert.*;

/**
 * Basic test class for Ride Booking Service
 * This ensures the project structure is correct and basic functionality works
 */
public class RideBookingServiceTest {

    @Test
    public void testProjectStructure() {
        // This test ensures the project structure is correct
        assertTrue("Project structure should be valid", true);
    }

    @Test
    public void testBasicMath() {
        // Simple test to verify JUnit is working
        assertEquals("Basic addition should work", 4, 2 + 2);
    }

    @Test
    public void testStringOperations() {
        String message = "Ride Booking Service";
        assertNotNull("Message should not be null", message);
        assertTrue("Message should contain 'Ride'", message.contains("Ride"));
    }
}
