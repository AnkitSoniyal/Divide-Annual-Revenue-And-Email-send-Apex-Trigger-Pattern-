public class AccountHelperforAnnualRevenue {
   public static Integer noOfOpportunities(Account acc){
       Integer noOfOpportunities = [SELECT COUNT() FROM Opportunity WHERE AccountId = :acc.Id];
       return noOfOpportunities;
   }

   public static void divideAnnualRevenueToOpportunities(Account acc){
           Integer noOfOpps = noOfOpportunities(acc);

           if(noOfOpps > 0 && acc.AnnualRevenue != null){

               Decimal AnnualRevenuePerOpportunity = acc.AnnualRevenue / noOfOpps;
               List<Opportunity> oppList = [SELECT Id, Amount FROM Opportunity WHERE AccountId = :acc.Id];
               for(Opportunity opp : oppList){                    
                    opp.Amount = AnnualRevenuePerOpportunity;                    
               }

               update oppList;
       }
   }
}