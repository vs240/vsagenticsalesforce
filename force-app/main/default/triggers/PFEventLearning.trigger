trigger PFEventLearning on Cloud_News__e (after insert) {
list<Case> st=new list<Case>();
for(Cloud_News__e ch: Trigger.New)
{
    Case c=new Case();
    if(ch.Urgent__c)
    {
    c.Subject='News Alert: '+ch.Location__c;
    c.Description=ch.News_Content__c;
    c.Priority='High';
    st.add(c);
    }
}
insert st;
}