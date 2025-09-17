public class SendCreationEmail {
    public static void sendEmail(SObject so){
        if(so==null ){
            System.debug('No SObject passed to the method');
            return;
        }else{
        //String ObjectName = so.getSObjectType().getDescribe().getName();
    List<EmailTemplate> templates = [
        SELECT Id 
        FROM EmailTemplate 
        WHERE DeveloperName = 'Email_For_Creation' 
        AND IsActive = true 
        LIMIT 1
    ];
    if (templates.isEmpty()) {
        System.debug('No email template found with DeveloperName = Email_For_Creation');
        return; // or throw a custom exception
    }
    EmailTemplate et = templates[0];

    List<User> admins = [
        SELECT Id, Email 
        FROM User 
        WHERE Profile.Name = 'System Administrator' 
        AND IsActive = true 
        LIMIT 1
    ];
    if (admins.isEmpty()) {
        System.debug('No active System Administrator found');
        return;
    }
    User systemAdmin = admins[0];

    Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
    mail.setTemplateId(et.Id);
    mail.setTargetObjectId(systemAdmin.Id);
    mail.setWhatId(so.Id);
    mail.setSaveAsActivity(false);
    Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });

        // System.debug('ObjectName is ' + ObjectName);
        // System.debug('et is ' + et);
        // System.debug('systemAdmin is ' + systemAdmin);
        // System.debug('mail is ' + mail);

        }

    }
}