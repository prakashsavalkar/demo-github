public class DateFormatter {
    public string getFormattedDate(DateHelper helper)
    {
        return 'Todays Date is :::> '+ helper.getTodaysDate();
    }
}

/*
Helper class

public class DateHelper {
	public string getTodaysDate()
    {
        return Date.Today().format();
    }
}

*/

/*
DateFormatter df = new DateFormatter();
DateHelper dh = new DateHelper();
String output = df.getFormattedDate(dh);
System.debug('output ===> '+output);
*/