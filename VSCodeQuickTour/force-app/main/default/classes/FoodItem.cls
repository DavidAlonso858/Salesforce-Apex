public with sharing class FoodItem {
    public String name { get; set; }
    public Date expirationDate { get; set; }
    
    public boolean isExpired() {
        return expirationDate < Date.today();
    }
}