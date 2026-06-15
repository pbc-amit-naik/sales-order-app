sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/salesordersapp/salesorderui/test/integration/pages/SalesOrderList",
	"com/salesordersapp/salesorderui/test/integration/pages/SalesOrderObjectPage"
], function (JourneyRunner, SalesOrderList, SalesOrderObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/salesordersapp/salesorderui') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderList: SalesOrderList,
			onTheSalesOrderObjectPage: SalesOrderObjectPage
        },
        async: true
    });

    return runner;
});

