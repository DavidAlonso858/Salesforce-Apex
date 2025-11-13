public with sharing class PruebaCuenta {
    public static void taskCuenta(List<Account> listAccounts) {
        
        List<Task> tasks = new List<Task>();
        
        for (Account acc : listAccounts) {
            Task task1 = new Task();
            task1.WhatId = acc.Id;
            task1.Subject = 'Review Account Data';
            task1.ActivityDate = Date.today().addDays(7);
            tasks.add(task1);
        }
        
        if (!tasks.isEmpty()) {
            insert tasks;
        }
    }
}