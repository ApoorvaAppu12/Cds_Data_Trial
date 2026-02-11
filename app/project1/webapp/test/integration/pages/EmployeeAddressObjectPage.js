sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'myspace.project1',
            componentId: 'EmployeeAddressObjectPage',
            contextPath: '/Employee/addresses'
        },
        CustomPageDefinitions
    );
});