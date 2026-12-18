public class BulkDmlHelper {

    public static void createBulkLead()
    {
    	List<Lead> listLead = new List<Lead>();
        for(integer counter = 1; counter<=100; counter++)
        {
        Lead ld = new Lead();
        ld.firstName = 'Bulk';
        ld.lastName = 'Lead Record - '+counter;
        ld.Company = 'Rudransh Info Tech';
        ld.AnnualRevenue = 50000;
        ld.Status = 'Open - Not Contacted';
        ld.Rating = 'Warm';
        ld.Industry = 'Information Technology';
        ld.LeadSource = 'Web';
        ld.Email = 'BulkLead'+counter+'@rudrainfo.com';
        listLead.add(ld);
        }
    	if(! listLead.isEmpty())
            insert listLead;
    } 
}