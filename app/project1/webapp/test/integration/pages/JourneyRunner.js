sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"myspace/project1/test/integration/pages/EmployeeList",
	"myspace/project1/test/integration/pages/EmployeeObjectPage",
	"myspace/project1/test/integration/pages/EmployeeAddressObjectPage"
], function (JourneyRunner, EmployeeList, EmployeeObjectPage, EmployeeAddressObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('myspace/project1') + '/test/flpSandbox.html#myspaceproject1-tile',
        pages: {
			onTheEmployeeList: EmployeeList,
			onTheEmployeeObjectPage: EmployeeObjectPage,
			onTheEmployeeAddressObjectPage: EmployeeAddressObjectPage
        },
        async: true
    });

    return runner;
});

