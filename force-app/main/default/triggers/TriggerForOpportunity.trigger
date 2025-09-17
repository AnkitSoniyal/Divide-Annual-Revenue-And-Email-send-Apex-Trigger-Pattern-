trigger TriggerForOpportunity on Opportunity (before insert, before update, before delete, after insert, after update, after delete, after undelete) {
     TriggerForAnnualRevenue.initialHandler(Opportunity.sObjectType);
}