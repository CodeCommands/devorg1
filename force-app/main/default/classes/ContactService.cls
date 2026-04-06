public with sharing class ContactService {

    public static Contact getById(Id contactId) {
        return [
            SELECT Id, FirstName, LastName, Email, Phone, AccountId
            FROM Contact
            WHERE Id = :contactId
            LIMIT 1
        ];
    }

    public static List<Contact> getByAccount(Id accountId) {
        return [
            SELECT Id, FirstName, LastName, Email
            FROM Contact
            WHERE AccountId = :accountId
            ORDER BY LastName ASC
        ];
    }

    public static Contact create(String firstName, String lastName, String email, Id accountId) {
        Contact c = new Contact(
            FirstName = firstName,
            LastName  = lastName,
            Email     = email,
            AccountId = accountId
        );
        insert c;
        return c;
    }

    public static void deleteById(Id contactId) {
        delete [SELECT Id FROM Contact WHERE Id = :contactId LIMIT 1];
    }
}