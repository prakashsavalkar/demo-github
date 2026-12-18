public class OpportunityShareHandler {

    public static void doAfterInsert(List<Opportunity> newOppList){
        shareOppWithSystemAdmin(newOppList);
    }
    public static void shareOppWithSystemAdmin(List<Opportunity> newOppList){
        List<OpportunityShare> updateSharing = new List<OpportunityShare>();
        User usr = [Select ID, Name FROM User WHERE username = 'testinguserone@gmail.com' LIMIT 1];
             for(Opportunity opp : newOppList){
                if(opp.Amount>0){
                OpportunityShare oppShare = new OpportunityShare();
                oppShare.OpportunityId = opp.Id;
                oppShare.UserOrGroupId = usr.Id;                                   // Testing user id '0052w000009E8HsAAK'
                oppShare.RowCause = 'Manual';
                oppShare.OpportunityAccessLevel = 'Edit';
                updateSharing.add(oppShare); 
                    }
            }
            if(!updateSharing.isEmpty()){
                insert updateSharing;
            }
    }
}