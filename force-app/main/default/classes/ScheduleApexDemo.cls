public class ScheduleApexDemo implements Schedulable{
    public void execute(SchedulableContext sc){
        List<Account> accList = [Select id, name from Account];
        for(Account acc : accList){
            acc.Name = 'Schedule Update-'+acc.Name;
            accList.add(acc);
        }
        if(!accList.isEmpty()){
        update accList;
            }
    }
}