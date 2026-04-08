using { onboarding as db } from '../db/shema';

service OnboardingService {

  // -----------------------------------------
  // AUTHENTICATION
  // -----------------------------------------
  @requires: 'authenticated-user'

  // -----------------------------------------
  // ENTITY
  // -----------------------------------------
  @odata.draft.enabled
  @restrict: [

    // PMO → Full Access
    {
      grant: ['READ','CREATE','UPDATE','DELETE'],
      to   : 'PMO'
    },

    // Approver → Read + Update only
    {
      grant: ['READ','UPDATE'],
      to   : 'Approver'
    }
  ]
  entity OnboardingRequests as projection on db.OnboardingRequest {
    *,

    case status.code
        when 'APPROVED' then 3
        when 'PENDING'  then 2
        when 'REJECTED' then 1
        else 0
    end as statusCriticality : Integer
  }

  // -----------------------------------------
  // ACTIONS
  // -----------------------------------------
  actions {

    @restrict: [
      { grant: 'EXECUTE', to: 'PMO' }
    ]
    action submitRequest(ID : UUID);

    @restrict: [
      { grant: 'EXECUTE', to: 'Approver' }
    ]
    action approveRequest(ID : UUID);

    @restrict: [
      { grant: 'EXECUTE', to: 'Approver' }
    ]
    action rejectRequest(ID : UUID, reason : String);
  };

  // -----------------------------------------
  // OTHER ENTITIES
  // -----------------------------------------
  entity Comments as projection on db.Comments;

  entity Teams as projection on db.Teams;

  entity Status as projection on db.Statuses;

}