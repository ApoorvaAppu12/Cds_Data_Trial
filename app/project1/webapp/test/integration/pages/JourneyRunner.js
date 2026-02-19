sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"myspace/project1/test/integration/pages/FilesList",
	"myspace/project1/test/integration/pages/FilesObjectPage"
], function (JourneyRunner, FilesList, FilesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('myspace/project1') + '/test/flpSandbox.html#myspaceproject1-tile',
        pages: {
			onTheFilesList: FilesList,
			onTheFilesObjectPage: FilesObjectPage
        },
        async: true
    });

    return runner;
});

