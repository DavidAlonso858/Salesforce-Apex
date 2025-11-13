public with sharing class AccountActions {
    
    // para que el metodo de Apex pueda ser invocado desde el Flow con Action
    @InvocableMethod(label='Update Account Source')
    public static void updateAccount(List<Account> accounts) {
        
        for(Account acc : accounts) {
            acc.Name += '-'+ acc.AccountSource;
        }
        
        update accounts;
        
    }
}