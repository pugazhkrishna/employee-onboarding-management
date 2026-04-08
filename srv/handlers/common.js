module.exports = {

  async getRequest(tx, entity, ID) {
    const request = await tx.run(
      SELECT.one.from(entity).where({ ID })
    );
    if (!request) throw new Error('Request not found');
    return request;
  },

  async getApprover(tx, Approvers, team_ID, level) {
    return await tx.run(
      SELECT.one.from(Approvers)
        .where({ team_ID, level, isActive: true })
    );
  }

};