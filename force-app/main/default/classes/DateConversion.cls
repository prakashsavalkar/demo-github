public class DateConversion {
    public static Long covert_to_MillicescondsSinceEpoch(Datetime dt){
        Datetime dateTimeToConvert = dt;
        Long millisecondsSinceEpoch = dateTimeToConvert.getTime();
        System.debug('Milliseconds since epoch for '+dateTimeToConvert+' : ' + millisecondsSinceEpoch);  
        return millisecondsSinceEpoch;
    }
    
    public static Date convertMillisecondsToDate(Long millisecondsSinceEpoch) {
        Long value = millisecondsSinceEpoch;
        DateTime dt = DateTime.newInstance(value);
        Date dateValue = dt.date();
        return dateValue;
    }
}