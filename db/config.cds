// namespace onboarding.config;

// using { cuid, managed } from '@sap/cds/common';
// using onboarding.master.Teams from './master-data';

// entity Approvers : cuid, managed {
//   team   : Association to Teams;
//   role   : String(50);     // Manager, Lead, Client
//   email  : String(100);
//   level  : Integer;        // 1, 2, 3
//   isActive : Boolean default true;
// }