using {
  cuid,
  managed
} from '@sap/cds/common';

namespace onboarding;

/**
 * Main Entity - Onboarding Request
 */
entity OnboardingRequest : cuid, managed {

  // 🔹 Business Data
  email        : String(100);
  name         : String(100);
  role         : String(100);
  project      : String(100);

  // 🔹 Associations
  team         : Association to Teams;
  status       : Association to Statuses;

  // 🔹 Approval Control (VERY IMPORTANT)
  currentLevel : Integer; // 1 or 2
  maxLevel     : Integer; // = 2
  nextActionBy : String(100); // email of current owner (PMO / Manager / Lead)

  comments     : Composition of many Comments
                   on comments.parent = $self;
}



/**
 * Child Entity - Comments (Notes / Audit)
 */
entity Comments : cuid, managed {

  parent : Association to OnboardingRequest;

  text   : String(500);
}


entity Teams  {
 key code        : String(10); // ARIBA, SF, NONSAP
  name        : String(100); // SAP Ariba, SuccessFactors
  description : String(255);
  isActive    : Boolean default true;
}
entity Statuses {
  key code : String(20);
  text : String(50)
}
