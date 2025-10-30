import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAdd_abc123 {
    
    // Mock Calculator class for testing
    public static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals("5 + 3 should equal 8", 8, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals("-5 + (-3) should equal -8", -8, result);
    }
    
    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 0);
        assertEquals("0 + 0 should equal 0", 0, result);
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 0);
        assertEquals("5 + 0 should equal 5", 5, result);
    }
    
    @Test
    public void testAddPositiveAndNegative() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -5);
        assertEquals("10 + (-5) should equal 5", 5, result);
    }
}