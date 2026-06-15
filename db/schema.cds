namespace Sales;

using {cuid, managed } from '@sap/cds/common';

entity SalesOrder: cuid, managed {
    orderNumber : String  @mandatory @assert.unique;
    customerName: String  @mandatory;
    orderDate: Date  @mandatory; 
    deliveryDate: Date;
    status: String  @mandatory @assert.range enum {New; In_Progress = 'In Progress'; Delivered; Cancelled};
    totalAmount: Decimal  @mandatory;
    remarks: String;
    items: Composition of many SalesOrderItem on items.order = $self;
}

entity SalesOrderItem: cuid {
    order: Association to SalesOrder;
    productName: String @mandatory;
    quantity: Integer @mandatory;
    unitPrice: Decimal @mandatory;
    lineTotal: Decimal;
}