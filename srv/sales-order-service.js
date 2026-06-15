const cds = require('@sap/cds');

module.exports = class SalesOrderAPI extends cds.ApplicationService {
    async init() {
        const { SalesOrder } = this.entities;

        this.before('CREATE', SalesOrder, async req => {
            const items = req.data.items;

            if (!items || items.length === 0) {
                req.error(400, 'Order must have at least one item')
            }

            for (const item of items) {
                if (item.quantity <= 0) req.error(400, 'Quantity must be greater than zero')
                if (item.unitPrice <= 0) req.error(400, 'Unit price must be greater than zero')
            }
        })

        await super.init();
    }
}