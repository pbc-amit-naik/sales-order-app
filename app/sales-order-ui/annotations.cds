using SalesOrderAPI from '../../srv/sales-order-service';

annotate SalesOrderAPI.SalesOrder with @(
    UI.LineItem           : [
        {
            $Type: 'UI.DataField',
            Value: orderNumber
        },
        {
            $Type: 'UI.DataField',
            Value: customerName
        },
        {
            $Type: 'UI.DataField',
            Value: orderDate
        },
        {
            $Type: 'UI.DataField',
            Value: deliveryDate
        },
        {
            $Type: 'UI.DataField',
            Value: status
        },
        {
            $Type: 'UI.DataField',
            Value: totalAmount
        },
        {
            $Type: 'UI.DataField',
            Value: remarks
        }
    ],


    UI.SelectionFields    : [
        status,
        orderNumber,
        customerName
    ],

    //details page header information
    UI.HeaderInfo         : {
        TypeName      : 'Sales Order',
        TypeNamePlural: 'Sales Orders',
        Title         : {Value: orderNumber},
        Description   : {Value: customerName}
    },

    //details page sections
    UI.Facets             : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target: '@UI.FieldGroup#General'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Line Items',
            Target: 'items/@UI.LineItem'
        }
    ],

    UI.FieldGroup #General: {Data: [
        {Value: orderNumber},
        {Value: customerName},
        {Value: orderDate},
        {Value: deliveryDate},
        {Value: status},
        {Value: totalAmount},
        {Value: remarks}
    ]},
);

//for facets 'Line Items'
annotate SalesOrderAPI.SalesOrderItem with @(
    UI.LineItem : [
        {
            $Type: 'UI.DataField',
            Value: productName
        },
        {
            $Type: 'UI.DataField',
            Value: quantity
        },
        {
            $Type: 'UI.DataField',
            Value: unitPrice
        },
        {
            $Type: 'UI.DataField',
            Value: lineTotal
        }
    ]
);

// entity label for fields
annotate SalesOrderAPI.SalesOrder with {
    orderNumber   @title: 'Order Number';
    customerName  @title: 'Customer Name'  @mandatory;
    orderDate     @title: 'Order Date'     @mandatory;
    deliveryDate  @title: 'Delivery Date';
    status        @title: 'Status';
    totalAmount   @title: 'Total Amount';
    remarks       @title: 'Remarks';
};

annotate SalesOrderAPI.SalesOrderItem with {
    productName @title: 'Product';
    quantity    @title: 'Quantity';
    unitPrice   @title: 'Unit Price';
    lineTotal   @title: 'Line Total';
};