public with sharing class TriggerForAnnualRevenue {
        public static void initialHandler(Schema.sObjectType soType){
            ITrigger handler = getHandler(soType);
            if(handler != null){
                execute(handler);
            }else {
                throw new TriggerException('No handler found for the given sObjectType: ' + soType);
            }
        }

        private static ITrigger getHandler(Schema.sObjectType soType){
            if(soType!= null){
                String soTypeName = soType.getDescribe().getName();
                soTypeName = soTypeName + 'Handler';
                Type t= Type.forName(soTypeName);
                if(t!= null){
                    Object typeInstance = t.newInstance();
                    if(typeInstance instanceof ITrigger){
                        return (ITrigger)typeInstance;
                    }
                }
            }
            
            // if(soType == Account.sObjectType){
            //     return new AccountHandler();
            // }
            // if(soType == Opportunity.sObjectType){
            //     return new OpportunityHandler();
            // }
            return null;
        }

        private static void execute(ITrigger handler){
            if(Trigger.isBefore){
                handler.bulkBefore();
                if(Trigger.isInsert){
                    for(SObject so : Trigger.new){
                        handler.beforeInsert(so);
                    }
                } else if(Trigger.isUpdate){
                    for(SObject so : Trigger.old){
                        handler.beforeUpdate(so, Trigger.newMap.get(so.Id));
                    }
                } 
            } else if(Trigger.isAfter){
                handler.bulkAfter();
                if(Trigger.isInsert){
                    for(SObject so : Trigger.new){
                        handler.afterInsert(so);
                    }
                } else if(Trigger.isUpdate){
                    for(SObject so : Trigger.old){
                        handler.afterUpdate(so, Trigger.newMap.get(so.Id));
                    }
                }else if(Trigger.isDelete){
                     for (SObject so : Trigger.old)
                    {
                    handler.afterDelete(so);
                    }                    
                }else if(Trigger.isUndelete){
                    for(SObject so : Trigger.new){
                        handler.afterUndelete(so);
                    }
                }
            }
        }
}