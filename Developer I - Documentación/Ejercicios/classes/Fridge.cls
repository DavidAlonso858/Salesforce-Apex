/**
 * @description       : 
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 18-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
public with sharing class Fridge {
    public string modelNumber{
        get{
            return 'El modelo es :'+this.modelNumber;
        }
        set;
    }
    public integer numberInStock{get;set;}

    public Fridge(){

    }

    public Fridge(string modelNumber, Integer numberInStock){
        this.modelNumber = modelNumber;
        this.numberInStock = numberInStock;
    }

    public void updateStock(Integer numberOfUnits) {
        if (this.numberInStock >= numberOfUnits) {
            this.numberInStock -= numberOfUnits;
        } else {
            System.debug('No hay suficientes unidades para servir, actualmente hay ' + this.numberInStock + ' unidades');
        }
    }
}