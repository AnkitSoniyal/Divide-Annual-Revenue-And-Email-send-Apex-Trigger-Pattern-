public class OpportunityHelperForAmount {
    public static Account getAccount(Opportunity opp){
        return [SELECT Id, AnnualRevenue FROM Account WHERE Id = :opp.AccountId];
    }
   public static void updateAmountToOpportunities(Opportunity opp){
       Account acc = getAccount(opp);
       AccountHelperforAnnualRevenue.divideAnnualRevenueToOpportunities(acc);
   }

}