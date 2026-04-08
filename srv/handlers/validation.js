const cds = require('@sap/cds');

module.exports = (srv) => {

  const { OnboardingRequests } = srv.entities;

  srv.before('CREATE', OnboardingRequests, async (req) => {

    // const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    // if (req.data.email && !emailRegex.test(req.data.email)) {
    //   req.error(400, 'Invalid email format');
    // }

    const validTeams = ['MM', 'SD', 'FI', 'CO', 'PP', 'QM', 'PM', 'SF', 'ARIBA', 'NONSAP'];
    const validStatus = ['NEW', 'PENDING', 'APPROVED', 'REJECTED'];

    if (req.data.team_code && !validTeams.includes(req.data.team_code)) {
      req.error(400, 'Please select a valid Team from value help');
    }

    if (req.data.status_code && !validStatus.includes(req.data.status_code)) {
      req.error(400, 'Please select a valid Status from value help');
    }

    //   const { email, team_ID } = req.data;

    //   if (!email) req.error('Email is required');
    //   if (!team_ID) req.error('Team is required');

    //   const exists = await SELECT.one.from(OnboardingRequests)
    //     .where({ email });

    //   if (exists) {
    //     req.error('Employee already onboarded');
    //   }

    //   // Default values
    //   req.data.status_code = 'Draft';
    //   req.data.currentLevel = null;
    //   req.data.maxLevel = 2;
    //   req.data.nextActionBy = req.user.id;
    //   req.data.nextActionRole = 'PMO';

  });

};