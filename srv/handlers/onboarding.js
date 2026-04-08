module.exports = (srv) => {

  // CREATE
  srv.before('CREATE', 'OnboardingRequests', (req) => {
    if (!req.user.is('PMO')) {
      return req.reject(403, 'Only PMO can create requests');
    }

    req.data.status_code = 'PENDING';
    req.data.nextActionBy = 'Approver';
  });

  // UPDATE
  srv.before('UPDATE', 'OnboardingRequests', (req) => {

    if (!req.user.is('PMO')) {
      return req.reject(403, 'Only PMO can update requests');
    }

  });

  // DELETE
  srv.before('DELETE', 'OnboardingRequests', (req) => {

    if (!req.user.is('PMO')) {
      return req.reject(403, 'Only PMO can delete requests');
    }

  });

};