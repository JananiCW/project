type OrderInfo record {|
    string id;
    string customerId;
    string customerEmail;
    int total;
|};

type OrderWorkflowData record {|
    future<boolean> payment;
|};