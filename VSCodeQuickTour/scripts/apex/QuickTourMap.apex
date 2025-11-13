// Create a Map with Province codes and names (Spanish provinces)
Map<Integer, String> provinces = new Map<Integer, String>{
    28 => 'Madrid',
    8 => 'Barcelona',
    41 => 'Sevilla',
    46 => 'Valencia',
    29 => 'Málaga',
    31 => 'Navarra'
};

// Retrieve the value for key 28 and print it
System.debug('\n--- Retrieving value for key 28 ---');
String madridProvince = provinces.get(28);
System.debug('Province with code 28: ' + madridProvince);

// Check if a province code exists in the map
System.debug('\n--- Checking if province code exists ---');
Integer codeToCheck = 41; // Sevilla - exists
if (provinces.containsKey(codeToCheck)) {
    System.debug('Province code ' + codeToCheck + ': ' + provinces.get(codeToCheck)); // key and .get is the value
} else {
    System.debug('Province code ' + codeToCheck + ' not found.');
}

// Check for a non-existent province code
Integer nonExistentCode = 99;
System.debug('\n--- Checking for non-existent province code ---');
if (provinces.containsKey(nonExistentCode)) {
    System.debug('Province code ' + nonExistentCode + ': ' + provinces.get(nonExistentCode));
} else {
    System.debug('Province code ' + nonExistentCode + ' not found.');
}

// Iterate through the map and print keys and values
System.debug('\n--- Iterating through all provinces ---');
for (Integer code : provinces.keySet()) {
    System.debug('Key: ' + code + ' | Value: ' + provinces.get(code));
}

// Remove an entry from the map
String removedProvince = provinces.remove(31);
System.debug('Removed province: ' + removedProvince);
System.debug('Map size after removal: ' + provinces.size());
List<String> stringsList = new List<String>();

stringsList.add('David');
System.debug('varName >>' + stringsList);
// Print the map after removal
System.debug('\n--- Map after removal ---');
for (Integer code : provinces.keySet()) {
    System.debug('Key: ' + code + ' | Value: ' + provinces.get(code));
}

// ============================================
// PART 4: Exception Handling
// ============================================

// Create a list for exception demonstration
List<String> cities = new List<String>{'Madrid', 'Barcelona', 'Sevilla'};

System.debug('List size: ' + cities.size());
System.debug('Attempting to access index 10 (which doesn\'t exist)...');

try {
    String city = cities.get(10);
    System.debug('City at index 10: ' + city); // This line won't execute
} catch (ListException e) {
    System.debug('ERROR CAUGHT: ListException occurred!');
    System.debug('Exception Message: ' + e.getMessage());
    System.debug('Exception Type: ' + e.getTypeName());
}

System.debug('\n--- Program continues after exception handling ---');
System.debug('The program didn\'t crash because we handled the exception properly!');