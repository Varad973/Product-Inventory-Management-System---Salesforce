public class ProductInventoryController {
    public Product_Inventory__c prod {get; set;}
    public List<Product_Inventory__c> prodList {get; set;}

    public ProductInventoryController() {
        prod = new Product_Inventory__c();
        refreshList();
    }

    public void refreshList() {
        prodList = [SELECT Name, Product_Name__c, Serial_No__c, Manufacture_Date__c, Expiry_Date__c
                    FROM Product_Inventory__c ORDER BY CreatedDate DESC];
    }

    public PageReference saveProduct() {
        try {
            insert prod;
            prod = new Product_Inventory__c(); // Clear form
            refreshList();
        } catch (Exception e) {
            ApexPages.addMessages(e);
        }
        return null;
    }
}
