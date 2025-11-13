public class AccountHandler {
    public static Account insertNewAccount(String name, String accountNumber) {
        
        try {
            
            Account newAccount = new Account();
            newAccount.Name = name;
            newAccount.AccountNumber = accountNumber;
            
            insert newAccount;
            
            System.debug('Account creada por ID: ' + newAccount.Id);
            return newAccount;
            
        } catch (DmlException e) {
            System.debug('Error al crear la cuenta: ' + e.getMessage());
            return null;
        }
        
    }
    
}