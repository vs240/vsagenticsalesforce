public class CheckLoanEligibility {
    public class Request
    {
        @InvocableVariable(label='Age')
        public Integer age;
        @InvocableVariable(label='Monthly Income')
        public Decimal monthlyIncome;
        @InvocableVariable(label='Existing EMI')
        public Decimal existingEMI;
    }
    public class Response
    {
        @InvocableVariable(label='Loan Eligibility Message')
        public String message;
    }
    @InvocableMethod(label='Check Loan Eligibility')
    public static List<Response> checkEligibility(List<Request> requests)
    {
        List<Response> responseList=new List<Response>();
        if(requests==null || requests.isEmpty())
        {
            Response noDataResult=new Response();
            noDataResult.message='No request data provided';
            responseList.add(noDataResult);
            return responseList;
        }
        for(Request req : requests)
        {
            Response res=new Response();
            if(req.age==null || req.monthlyIncome==null || req.existingEMI==null)
            {
                res.message='Missing required inofrmation. Please provide age, monthly income, and existing EMI';
            }
            else if(req.age<21 || req.age>60)
            {
                res.message='Sorry, you are not eligible for a loan based on your age';
            }
            else
            {
                Decimal eligibleAmount=(req.monthlyIncome-req.existingEMI)*60;
                if(eligibleAmount<=0)
                {
                    res.message='Sorry, you are not eligible for a loan as your EMI equals or exceeds your income';
                }
                else
                {
                    res.message='You are eligible for a loan up to '+String.valueOf(eligibleAmount.setScale(2));
                }
            }
        }
        return responseList;
    }
    }