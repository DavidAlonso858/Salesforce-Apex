public with sharing class WareHouse {
    public List<Fridge> fridges { get; set; }
    
    public Warehouse(List<Fridge> fridges) {
        this.fridges = fridges;
    }
    
    public void printReport() {
        InventoryReport report = new InventoryReport();
        
        System.debug('Total stock in warehouse: ' + report.generate(this));
    }
    
    public class InventoryReport {
        Integer generate(Warehouse warehouse) {
            Integer totalStock = 0;
            
            for (Fridge fridge : warehouse.fridges) {
                totalStock += fridge.numberInStock;
            }
            
            return totalStock;
        }
    }
}