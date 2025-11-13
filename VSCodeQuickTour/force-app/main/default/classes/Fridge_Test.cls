@isTest
private class Fridge_Test {
    
    @isTest
    static void testFridgeClass() {
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        Test.startTest();
        // WHEN - Execute code that wants to test
        Fridge fridgeSinParametros = new Fridge();
        Fridge fridgeConParametros = new Fridge('Model-X', 10);
        
        FoodItem apple = new FoodItem();
        apple.name = 'Apple';
        apple.expirationDate = Date.today().addDays(30);
        
        Test.stopTest();
        // THAT - Make assertions
        // Assert de valores por defecto
        Assert.areEqual('Unknown', fridgeSinParametros.modelNumber, 'El modelo por defecto debe ser Unknown');
        Assert.areEqual(0, fridgeSinParametros.numberInStock, 'El stock por defecto debe ser 0');
        
        // Assert de valores iniciales
        Assert.areEqual('Model-X', fridgeConParametros.modelNumber, 'El modelo debe ser Model-X');
        Assert.areEqual(10, fridgeConParametros.numberInStock, 'El stock inicial debe ser 10');
        
        // Assert de comprobacion del update
        fridgeConParametros.updateStock(3);
        
        Assert.areEqual(7, fridgeConParametros.numberInStock, 'El stock después de updateStock debe ser 7');
        
        // Assert de agregar comida
        fridgeConParametros.addItem(apple);
        
        Assert.areEqual(1, fridgeConParametros.foodItems.size(), 'Debe haber un alimento en la lista');
        Assert.areEqual(false, fridgeConParametros.foodItems[0].isExpired(), 'No deberia estar expirado');
    }
}