using Sales from '../db/schema';

service SalesOrderAPI {
    entity SalesOrder as projection on Sales.SalesOrder;
    entity SalesOrderItem as projection on Sales.SalesOrderItem;
}

// enabling draft
annotate SalesOrderAPI.SalesOrder with @odata.draft.enabled;