public class ClosestToZeroFinder {
    public static String getClosestToZeroOrMinusOne(Map<String, Integer> inputMap) {
        if (inputMap == null || inputMap.isEmpty()) {
            return null;  // Return null if the map is empty
        }

        String closestKey = null;
        Integer closestValue = 0;
            // Start with a large number

        for (String key : inputMap.keySet()) {
            Integer currentValue = inputMap.get(key);
            // Check if the current value is closer to 0 or -1
            if (closestKey == null || Math.abs(currentValue) < Math.abs(closestValue) || 
                (Math.abs(currentValue) == Math.abs(closestValue) && currentValue < closestValue)) {
                closestKey = key;
                closestValue = currentValue;
            }
        }

        System.debug('The closest value to 0 or -1 is: ' + closestValue);
        return closestKey;
    }
}