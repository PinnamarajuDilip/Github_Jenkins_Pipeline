@isTest
private class AccountTriggerGitTest {

    // // Test Case 1: Valid Account Insert
    // @isTest
    // static void testValidAccountInsert() {

    //     Account acc = new Account(
    //         Name = 'Test Account',
    //         Industry = 'Technology',
    //         Rating = 'Cold',
    //         AnnualRevenue = 500000,
    //         NumberOfEmployees = 100
    //     );

    //     Test.startTest();
    //     insert acc;
    //     Test.stopTest();

    //     Account result = [
    //         SELECT Name, Industry, Rating
    //         FROM Account
    //         WHERE Id = :acc.Id
    //     ];

    //     System.assertEquals('Test Account', result.Name);
    //     System.assertEquals('Technology', result.Industry);
    //     System.assertEquals('Cold', result.Rating);
    // }


    // Test Case 2: Default Industry
    @isTest
    static void testDefaultIndustry() {

        Account acc = new Account(
            Name = 'Industry Test'
        );

        Test.startTest();
        insert acc;
        Test.stopTest();

        Account result = [
            SELECT Industry
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals('Other', result.Industry);
    }


    // // Test Case 3: Default Rating
    // @isTest
    // static void testDefaultRating() {

    //     Account acc = new Account(
    //         Name = 'Rating Test'
    //     );

    //     Test.startTest();
    //     insert acc;
    //     Test.stopTest();

    //     Account result = [
    //         SELECT Rating
    //         FROM Account
    //         WHERE Id = :acc.Id
    //     ];

    //     System.assertEquals('Warm', result.Rating);
    // }


    // Test Case 4: High Annual Revenue
    @isTest
    static void testHighAnnualRevenue() {

        Account acc = new Account(
            Name = 'High Revenue Account',
            AnnualRevenue = 2000000
        );

        Test.startTest();
        insert acc;
        Test.stopTest();

        Account result = [
            SELECT Rating
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals('Hot', result.Rating);
    }


    // Test Case 5: Negative Annual Revenue
    @isTest
    static void testNegativeAnnualRevenue() {

        Account acc = new Account(
            Name = 'Negative Revenue Account',
            AnnualRevenue = -50000
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(acc, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());

        System.assertEquals(
            'Annual Revenue cannot be negative.',
            result.getErrors()[0].getMessage()
        );
    }


    // Test Case 6: Negative Number of Employees
    @isTest
    static void testNegativeEmployees() {

        Account acc = new Account(
            Name = 'Negative Employees Account',
            NumberOfEmployees = -10
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(acc, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());

        System.assertEquals(
            'Number of Employees cannot be negative.',
            result.getErrors()[0].getMessage()
        );
    }


    // Test Case 7: Revenue Boundary Value
    @isTest
    static void testRevenueBoundary() {

        Account acc = new Account(
            Name = 'Boundary Account',
            AnnualRevenue = 1000000
        );

        Test.startTest();
        insert acc;
        Test.stopTest();

        Account result = [
            SELECT Rating
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals('Hot', result.Rating);
    }


    // Test Case 8: Update Annual Revenue
    @isTest
    static void testUpdateAnnualRevenue() {

        Account acc = new Account(
            Name = 'Update Revenue Account',
            AnnualRevenue = 500000
        );

        insert acc;

        acc.AnnualRevenue = 1500000;

        Test.startTest();
        update acc;
        Test.stopTest();

        Account result = [
            SELECT Rating
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals('Hot', result.Rating);
    }


    // Test Case 9: Invalid Account Update
    @isTest
    static void testInvalidAccountUpdate() {

        Account acc = new Account(
            Name = 'Invalid Update Account',
            AnnualRevenue = 500000
        );

        insert acc;

        acc.AnnualRevenue = -10000;

        Test.startTest();
        Database.SaveResult result = Database.update(acc, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());

        System.assertEquals(
            'Annual Revenue cannot be negative.',
            result.getErrors()[0].getMessage()
        );
    }


    // Test Case 10: Bulk Account Insert
    @isTest
    static void testBulkAccountInsert() {

        List<Account> accounts = new List<Account>();

        for (Integer i = 0; i < 200; i++) {

            accounts.add(new Account(
                Name = 'Bulk Account ' + i,
                AnnualRevenue = 2000000
            ));
        }

        Test.startTest();
        insert accounts;
        Test.stopTest();

        Set<Id> accountIds = new Set<Id>();

        for (Account acc : accounts) {
            accountIds.add(acc.Id);
        }

        List<Account> results = [
            SELECT Industry, Rating
            FROM Account
            WHERE Id IN :accountIds
        ];

        System.assertEquals(200, results.size());

        for (Account acc : results) {
            System.assertEquals('Hot', acc.Rating);
            System.assertEquals('Other', acc.Industry);
        }
    }
}

