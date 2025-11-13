// Create a List and add at least ten integer values
List<Integer> numbers = new List<Integer>{10, 25, 30, 45, 50, 65, 70, 85, 90, 100};

System.debug('===== PART 1: LIST OPERATIONS =====');

// Use a loop to iterate through the list and print each element
System.debug('\n--- Printing all elements in the list ---');
for (Integer num : numbers) {
    System.debug('Element: ' + num);
}

// Retrieve the first and last element
Integer firstElement = numbers.get(0);
Integer lastElement = numbers.get(numbers.size() - 1);

System.debug('\n--- First and Last Elements ---');
System.debug('First Element: ' + firstElement);
System.debug('Last Element: ' + lastElement);

// Iterate through the list and double each value
System.debug('\n--- Doubling each element value ---');
for (Integer i = 0; i < numbers.size(); i++) {
    numbers.set(i, numbers.get(i) * 2);
}

System.debug('Updated List after doubling: ' + numbers);


// PART 2: Working with Sets
// Create a Set and add at least six string elements
Set<String> letters = new Set<String>{'a', 'b', 'c', 'd', 'e', 'f'};

System.debug('\n===== PART 2: SET OPERATIONS =====');

// Use a loop to iterate through the set and print each element
System.debug('\n--- Printing all elements in the set ---');
for (String letter : letters) {
    System.debug('Element: ' + letter);
}

// Check if the set contains the string 'b'
System.debug('\n--- Checking for element \'b\' ---');
if (letters.contains('b')) {
    System.debug('Element \'b\' found');
} else {
    System.debug('Element \'b\' not found');
}

// Additional demonstration: Check for an element not in the set
System.debug('\n--- Checking for element \'z\' ---');
if (letters.contains('z')) {
    System.debug('Element \'z\' found');
} else {
    System.debug('Element \'z\' not found');
}
