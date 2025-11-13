public with sharing class Fridge {
    
    // Properties (instead of member variables)
    public String modelNumber { get; set; }
    public Integer numberInStock { get; set; }
    
    public List<FoodItem> foodItems = new List<FoodItem>();
    
    // Constructor without parameters
    public Fridge() {
        this.modelNumber = 'Unknown';
        this.numberInStock = 0;
    }
    
    public Fridge(String modelNumber, Integer numberInStock) {
        this.modelNumber = modelNumber;
        this.numberInStock = numberInStock;
    }
    
    public void updateStock(Integer removedStock) {
        this.numberInStock -= removedStock;
    }
    
    public void addItem(FoodItem item) {
        this.foodItems.add(item);
    }
    
}