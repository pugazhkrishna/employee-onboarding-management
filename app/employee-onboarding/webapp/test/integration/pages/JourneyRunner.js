sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"employeeonboarding/test/integration/pages/OnboardingRequestsList",
	"employeeonboarding/test/integration/pages/OnboardingRequestsObjectPage"
], function (JourneyRunner, OnboardingRequestsList, OnboardingRequestsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('employeeonboarding') + '/test/flpSandbox.html#employeeonboarding-tile',
        pages: {
			onTheOnboardingRequestsList: OnboardingRequestsList,
			onTheOnboardingRequestsObjectPage: OnboardingRequestsObjectPage
        },
        async: true
    });

    return runner;
});

