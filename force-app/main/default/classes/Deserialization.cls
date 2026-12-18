public class Deserialization {    // call : Deserialization.intdeserialize();
    public static void intdeserialize(){				//DeSerialize integer
        String JA = '10';											// DeSerialize data from 3rd party
        Integer A = (Integer)Json.deserialize(JA, Integer.class);  // Typecasting done ie converting a string into an integer by (Integer)
        System.debug('Integer is=== '+A*20);
    }
    public static void decimaldeserialize(){			// call : Deserialization.decimaldeserialize();
        String Jsalary = '22500.75';
        Decimal salary = (Decimal)JSON.deserialize(Jsalary, Decimal.class);
        System.debug('Salary is === '+salary);
    }
    public static void accountdeserialize(){			// call : Deserialization.accountdeserialize();
        String JCustomer = '{"Name":"Rudra Technology PVT Ltd", "Phone":"9689538585", "Fax":"987456321"}';
        Account acc = (Account)JSON.deserialize(JCustomer, Account.class);
        System.debug('Account is ==== '+acc);
        Insert acc;
    }
    public static void strictdesarlize(){           // call : Deserialization.strictdesarlize();
        String JCustomer2 = '{"Name":"Rudra Technology LLC", "Phone":"7689538585", "Fax":"5087456321", "Lastname":"Rambo","Email":"ram@gmail.com"}';
        Account acc2 = (Account)JSON.deserializeStrict(JCustomer2, Account.class);
        System.debug('Account is ==== '+acc2);
    }
    public static void untypeddeserialize(){           // call : Deserialization.untypeddeserialize();
        String JCustomer1 = '{"Name":"Rudra Tech Inc", "Phone":"9689538686", "Fax":"987454777", "Lastname":"Savalkar","Email":"zora@gmail.com"}';
        Map<String, Object> acc1 = (Map<String, Object>)JSON.deserializeUntyped(JCustomer1); // map acc1 has details for account and contact
        System.debug('Account is ==== '+acc1);
        System.debug('ACC1 Map KeySet ==== '+acc1.keyset());
        System.debug('ACC1 Map Values ==== '+acc1.values());
        String nm = (String) acc1.get('Name');        // Fetching values from map 
        String ph = (String) acc1.get('Phone');		//typecasting done because name is an object ie value so typecasting id done from object to string	
        String fx = (String) acc1.get('Fax');
        String ln = (String) acc1.get('Lastname');
        String em = (String) acc1.get('Email');
        Account acc = new Account();
        acc.Name = nm;								// Consuming the values from JSON to account and contact				
        acc.Phone = ph;
        acc.Fax = fx;
        Insert acc;
        Contact con = new Contact();
        con.LastName = ln;
        con.Email = em;
        Insert con;
    }
    
}