const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

    const { SalesOrder } = this.entities;

    const { SELECT } = cds.ql;
    
    this.before('SAVE', SalesOrder, async req => {
        const order = req.data;
        if (!order.items?.length) return req.error(400, 'At least one line item is required');
        const duplicateOrder = await SELECT.one.from(SalesOrder).where({
            orderNumber: order.orderNumber,
            ID: { '!=': order.ID }
        });
        if (duplicateOrder) return req.error(400, `Order number '${order.orderNumber}' already exists`);
        order.totalAmount = order.items.reduce((sum, item) => sum + (Number(item.quantity) * Number(item.unitPrice)), 0);
    });
});