// tableextension 50102 AccountExt extends "CRM Account"
// {
//   Description = 'Business that represents a customer or potential customer. The company that is billed in business transactions.';

//   fields
//   {
//     field(223; TimeSpentByMeOnEmailAndMeetings; Text[1250])
//     {
//       ExternalName = 'timespentbymeonemailandmeetings';
//       ExternalType = 'String';
//       ExternalAccess = Read;
//       Description = 'Total time spent for emails (read and write) and meetings by me in relation to account record.';
//       Caption = 'Time Spent by me';
//     }
//     field(236; PrimarySatoriId; Text[200])
//     {
//       ExternalName = 'primarysatoriid';
//       ExternalType = 'String';
//       Description = 'Primary Satori ID for Account';
//       Caption = 'Primary Satori ID';
//     }
//     field(237; PrimaryTwitterId; Text[128])
//     {
//       ExternalName = 'primarytwitterid';
//       ExternalType = 'String';
//       Description = 'Primary Twitter ID for Account';
//       Caption = 'Primary Twitter ID';
//     }
//     field(241; OnHoldTime; Integer)
//     {
//       ExternalName = 'onholdtime';
//       ExternalType = 'Integer';
//       ExternalAccess = Read;
//       Description = 'Shows how long, in minutes, that the record was on hold.';
//       Caption = 'On Hold Time (Minutes)';
//     }
//     field(242; LastOnHoldTime; Datetime)
//     {
//       ExternalName = 'lastonholdtime';
//       ExternalType = 'DateTime';
//       Description = 'Contains the date and time stamp of the last on hold time.';
//       Caption = 'Last On Hold Time';
//     }
//     field(244; FollowEmail; Boolean)
//     {
//       ExternalName = 'followemail';
//       ExternalType = 'Boolean';
//       Description = 'Information about whether to allow following email activity like opens, attachment views and link clicks for emails sent to the account.';
//       Caption = 'Follow Email Activity';
//     }
//     field(247; MarketingOnly; Boolean)
//     {
//       ExternalName = 'marketingonly';
//       ExternalType = 'Boolean';
//       Description = 'Whether is only for marketing';
//       Caption = 'Marketing Only';
//     }
//     field(10001; OriginatingLeadId; GUID)
//     {
//       ExternalName = 'originatingleadid';
//       ExternalType = 'Lookup';
//       ExternalAccess = Insert;
//       Description = 'Shows the lead that the account was created from if the account was created by converting a lead in Microsoft Dynamics 365. This is used to relate the account to data on the originating lead for use in reporting and analytics.';
//       Caption = 'Originating Lead';
//       TableRelation = "CDS Lead".LeadId;
//     }
//     field(10019; TeamsFollowed; Integer)
//     {
//       ExternalName = 'teamsfollowed';
//       ExternalType = 'Integer';
//       Description = 'Number of users or conversations followed the record';
//       Caption = 'TeamsFollowed';
//     }
//     field(10022; msdyn_gdproptout; Boolean)
//     {
//       ExternalName = 'msdyn_gdproptout';
//       ExternalType = 'Boolean';
//       Description = 'Describes whether account is opted out or not';
//       Caption = 'GDPR Optout';
//     }
//     field(10028; Adx_CreatedByIPAddress; Text[100])
//     {
//       ExternalName = 'adx_createdbyipaddress';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Created By (IP Address)';
//     }
//     field(10029; Adx_CreatedByUsername; Text[100])
//     {
//       ExternalName = 'adx_createdbyusername';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Created By (User Name)';
//     }
//     field(10030; Adx_ModifiedByIPAddress; Text[100])
//     {
//       ExternalName = 'adx_modifiedbyipaddress';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Modified By (IP Address)';
//     }
//     field(10031; Adx_ModifiedByUsername; Text[100])
//     {
//       ExternalName = 'adx_modifiedbyusername';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Modified By (User Name)';
//     }









//   }
// }