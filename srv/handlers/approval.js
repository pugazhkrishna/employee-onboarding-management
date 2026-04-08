module.exports = (srv) => {

  // APPROVE
  srv.on('approveRequest', async (req) => {

    if (!req.user.is('Approver')) {
      return req.reject(403, 'Only Approver can approve requests');
    }

    const { ID } = req.data;

    const tx = cds.transaction(req);

    const record = await tx.run(
      SELECT.one.from('OnboardingRequests').where({ ID })
    );

    if (!record) {
      return req.reject(404, 'Request not found');
    }

    // Optional: Only allow if PENDING
    if (record.status_code !== 'PENDING') {
      return req.reject(400, 'Only PENDING requests can be approved');
    }

    await tx.run(
      UPDATE('OnboardingRequests')
        .set({
          status_code: 'APPROVED',
          nextActionBy: null
        })
        .where({ ID })
    );

    return { message: 'Approved successfully' };
  });


  // REJECT
  srv.on('rejectRequest', async (req) => {

    if (!req.user.is('Approver')) {
      return req.reject(403, 'Only Approver can reject requests');
    }

    const { ID, reason } = req.data;

    const tx = cds.transaction(req);

    const record = await tx.run(
      SELECT.one.from('OnboardingRequests').where({ ID })
    );

    if (!record) {
      return req.reject(404, 'Request not found');
    }

    if (record.status_code !== 'PENDING') {
      return req.reject(400, 'Only PENDING requests can be rejected');
    }

    await tx.run(
      UPDATE('OnboardingRequests')
        .set({
          status_code: 'REJECTED',
          nextActionBy: null
        })
        .where({ ID })
    );

    return { message: 'Rejected successfully' };
  });

};