sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"myspace/fileupload/test/integration/pages/FilesList",
	"myspace/fileupload/test/integration/pages/FilesObjectPage"
], function (JourneyRunner, FilesList, FilesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('myspace/fileupload') + '/test/flpSandbox.html#myspacefileupload-tile',
        pages: {
			onTheFilesList: FilesList,
			onTheFilesObjectPage: FilesObjectPage
        },
        async: true
    });

    return runner;
});

