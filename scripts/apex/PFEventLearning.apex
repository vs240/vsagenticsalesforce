Cloud_News__e news=new Cloud_News__e(Location__c='Gurugram',Urgent__c=true,News_Content__c='Old Delhi gurgaon road is closed today');
Database.SaveResult sr=EventBus.publish(news);
if(sr.isSuccess()){
    System.debug('Event Published Successfully');
}
else{
    for(Database.Error err: sr.getErrors()){
        System.debug('Error Returned '+err.getStatusCode()+' - '+err.getMessage());
    }
}
