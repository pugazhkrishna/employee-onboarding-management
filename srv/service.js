const cds = require('@sap/cds');

const onboarding = require('./handlers/onboarding');
const approval = require('./handlers/approval');
const validation = require('./handlers/validation');

module.exports = cds.service.impl(function () {

  onboarding(this);
  approval(this);
  validation(this);

});