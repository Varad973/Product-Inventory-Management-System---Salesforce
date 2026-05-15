// =========================================
// PRODUCT INVENTORY SYSTEM — Execute Anonymous
// Change 'choice' to test different options
// =========================================

Integer choice = 1; // Change this number (1=Add, 2=View, 3=Update, 4=Delete)

// Input Data (change as needed)
String  productName     = 'Paracetamol 500mg';
String  serialNo        = 'SN-20250001';
Date    manufactureDate = Date.newInstance(2025, 1, 10);
Date    expiryDate      = Date.newInstance(2027, 1, 10);
String  productIdTarget = 'PROD-0001'; // Use actual auto-number from your org

switch on choice {
    when 1 {
        ProductInventoryManager.addProduct(productName, serialNo, manufactureDate, expiryDate);
    }
    when 2 {
        ProductInventoryManager.viewProducts();
    }
    when 3 {
        ProductInventoryManager.updateExpiryDate(productIdTarget, Date.newInstance(2028, 6, 1));
    }
    when 4 {
        ProductInventoryManager.deleteProduct(productIdTarget);
    }
    when else {
        System.debug('Invalid Choice! Please enter 1, 2, 3, or 4.');
    }
}
