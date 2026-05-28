trigger OrderEventTrigger on Order_Event__e  (after insert) {
    list<Task> ob=new list<Task>();
    for(Order_Event__e event: Trigger.New)
    {
        if(event.has_Shipped__c){
            Task t=new Task();
            t.Priority='Medium';
            t.Subject='Follow up on shipped order 105';
            t.OwnerId=event.CreatedById;
            ob.add(t);
        }

    }
    insert ob;

}