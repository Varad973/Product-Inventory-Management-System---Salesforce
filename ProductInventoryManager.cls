public class ProductInventoryManager {

    // 1. Add Product
    public static void addProduct(String productName, String serialNo, Date manufactureDate, Date expiryDate) {
        Product_Inventory__c prod = new Product_Inventory__c(
            Product_Name__c = productName,
            Serial_No__c = serialNo,
            Manufacture_Date__c = manufactureDate,
            Expiry_Date__c = expiryDate
        );
        insert prod;
        System.debug('Product added successfully! ID: ' + prod.Name);
    }

    // 2. View All Products
    public static void viewProducts() {
        List<Product_Inventory__c> prodList = [SELECT Name, Product_Name__c, Serial_No__c, Manufacture_Date__c, Expiry_Date__c FROM Product_Inventory__c];
        System.debug('--- Product Inventory List ---');
        for (Product_Inventory__c p : prodList) {
            System.debug('ID: ' + p.Name + ' | Product: ' + p.Product_Name__c + ' | Serial: ' + p.Serial_No__c + ' | Expiry: ' + p.Expiry_Date__c);
        }
    }

    // 3. Update Expiry Date
    public static void updateExpiryDate(String productId, Date newExpiryDate) {
        Product_Inventory__c prod = [SELECT Id FROM Product_Inventory__c WHERE Name = :productId LIMIT 1];
        prod.Expiry_Date__c = newExpiryDate;
        update prod;
        System.debug('Expiry Date updated for Product ID: ' + productId);
    }

    // 4. Delete Product
    public static void deleteProduct(String productId) {
        Product_Inventory__c prod = [SELECT Id FROM Product_Inventory__c WHERE Name = :productId LIMIT 1];
        delete prod;
        System.debug('Product deleted successfully.');
    }
}
