// tableextension 50100 LicenseeExt extends "CRM Contact"
// {
//   Description = 'Person with whom a business unit has a relationship, such as customer, supplier, and colleague.';

//   fields
//   {
//     field(246; OnHoldTime; Integer)
//     {
//       ExternalName = 'onholdtime';
//       ExternalType = 'Integer';
//       ExternalAccess = Read;
//       Description = 'Shows how long, in minutes, that the record was on hold.';
//       Caption = 'On Hold Time (Minutes)';
//     }
//     field(247; LastOnHoldTime; Datetime)
//     {
//       ExternalName = 'lastonholdtime';
//       ExternalType = 'DateTime';
//       Description = 'Contains the date and time stamp of the last on hold time.';
//       Caption = 'Last On Hold Time';
//     }
//     field(249; FollowEmail; Boolean)
//     {
//       ExternalName = 'followemail';
//       ExternalType = 'Boolean';
//       Description = 'Information about whether to allow following email activity like opens, attachment views and link clicks for emails sent to the contact.';
//       Caption = 'Follow Email Activity';
//     }
//     field(254; TimeSpentByMeOnEmailAndMeetings; Text[1250])
//     {
//       ExternalName = 'timespentbymeonemailandmeetings';
//       ExternalType = 'String';
//       ExternalAccess = Read;
//       Description = 'Total time spent for emails (read and write) and meetings by me in relation to the contact record.';
//       Caption = 'Time Spent by me';
//     }
//     field(306; MarketingOnly; Boolean)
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
//       Description = 'Shows the lead that the contact was created if the contact was created by converting a lead in Microsoft Dynamics 365. This is used to relate the contact to the data on the originating lead for use in reporting and analytics.';
//       Caption = 'Originating Lead';
//       TableRelation = "CDS Lead".LeadId;
//     }
//     field(10010; TeamsFollowed; Integer)
//     {
//       ExternalName = 'teamsfollowed';
//       ExternalType = 'Integer';
//       Description = 'Number of users or conversations followed the record';
//       Caption = 'TeamsFollowed';
//     }
//     field(10011; BusinessCard; BLOB)
//     {
//       ExternalName = 'businesscard';
//       ExternalType = 'Memo';
//       Description = 'Stores Image of the Business Card';
//       Caption = 'Business Card';
//       Subtype = Memo;
//     }
//     field(10012; BusinessCardAttributes; Text[2048])
//     {
//       ExternalName = 'businesscardattributes';
//       ExternalType = 'String';
//       Description = 'Stores Business Card Control Properties.';
//       Caption = 'BusinessCardAttributes';
//     }
//     field(10013; msdyn_orgchangestatus; Option)
//     {
//       ExternalName = 'msdyn_orgchangestatus';
//       ExternalType = 'Picklist';
//       Description = 'Whether or not the contact belongs to the associated account';
//       Caption = 'Not at Company Flag';
//       InitValue = NoFeedback;
//       OptionMembers = NoFeedback, NotAtCompany, Ignore;
//       OptionOrdinalValues = 0, 1, 2;
//     }
//     field(10015; msdyn_decisioninfluencetag; Option)
//     {
//       ExternalName = 'msdyn_decisioninfluencetag';
//       ExternalType = 'Picklist';
//       Description = 'Indicate buying influence using labels';
//       Caption = 'Decision influence labels';
//       InitValue = " ";
//       OptionMembers = " ", DecisionMaker, Influencer, Blocker, Unknown;
//       OptionOrdinalValues = -1, 0, 1, 2, 3;
//     }
//     field(10017; msdyn_isassistantinorgchart; Boolean)
//     {
//       ExternalName = 'msdyn_isassistantinorgchart';
//       ExternalType = 'Boolean';
//       Description = 'Describes if the contact is an assistant in org chart';
//       Caption = 'Is Assistant';
//     }
//     field(10019; msdyn_gdproptout; Boolean)
//     {
//       ExternalName = 'msdyn_gdproptout';
//       ExternalType = 'Boolean';
//       Description = 'Describes whether contact is opted out or not';
//       Caption = 'GDPR Optout';
//     }
//     field(10025; Adx_CreatedByIPAddress; Text[100])
//     {
//       ExternalName = 'adx_createdbyipaddress';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Created By IP Address';
//     }
//     field(10026; Adx_CreatedByUsername; Text[100])
//     {
//       ExternalName = 'adx_createdbyusername';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Created By Username';
//     }
//     field(10027; Adx_ModifiedByIPAddress; Text[100])
//     {
//       ExternalName = 'adx_modifiedbyipaddress';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Modified By IP Address';
//     }
//     field(10028; Adx_ModifiedByUsername; Text[100])
//     {
//       ExternalName = 'adx_modifiedbyusername';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Modified By Username';
//     }
//     field(10029; Adx_OrganizationName; Text[250])
//     {
//       ExternalName = 'adx_organizationname';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Organization Name';
//     }
//     field(10030; Adx_TimeZone; Integer)
//     {
//       ExternalName = 'adx_timezone';
//       ExternalType = 'Integer';
//       Description = '';
//       Caption = 'Time Zone';
//     }
//     field(10031; msa_managingpartnerid; GUID)
//     {
//       ExternalName = 'msa_managingpartnerid';
//       ExternalType = 'Lookup';
//       Description = 'Unique identifier for Account associated with Contact.';
//       Caption = 'Managing Partner';
//       TableRelation = "CRM Account".AccountId;
//     }
//     field(10034; msdyn_disablewebtracking; Boolean)
//     {
//       ExternalName = 'msdyn_disablewebtracking';
//       ExternalType = 'Boolean';
//       Description = 'Indicates that the contact has opted out of web tracking.';
//       Caption = 'Disable Web Tracking';
//     }
//     field(10036; msdyn_isminor; Boolean)
//     {
//       ExternalName = 'msdyn_isminor';
//       ExternalType = 'Boolean';
//       Description = 'Indicates that the contact is considered a minor in their jurisdiction.';
//       Caption = 'Is Minor';
//     }
//     field(10038; msdyn_isminorwithparentalconsent; Boolean)
//     {
//       ExternalName = 'msdyn_isminorwithparentalconsent';
//       ExternalType = 'Boolean';
//       Description = 'Indicates that the contact is considered a minor in their jurisdiction and has parental consent.';
//       Caption = 'Is Minor with Parental Consent';
//     }
//     field(10040; msdyn_portaltermsagreementdate; Datetime)
//     {
//       ExternalName = 'msdyn_portaltermsagreementdate';
//       ExternalType = 'DateTime';
//       Description = 'Indicates the date and time that the person agreed to the portal terms and conditions.';
//       Caption = 'Portal Terms Agreement Date';
//     }
//     field(10042; adx_profilealert; Boolean)
//     {
//       ExternalName = 'adx_profilealert';
//       ExternalType = 'Boolean';
//       Caption = 'Profile Alert';
//     }
//     field(10044; adx_profilealertdate; Datetime)
//     {
//       ExternalName = 'adx_profilealertdate';
//       ExternalType = 'DateTime';
//       Caption = 'Profile Alert Date';
//     }
//     field(10045; adx_profilealertinstructions; BLOB)
//     {
//       ExternalName = 'adx_profilealertinstructions';
//       ExternalType = 'Memo';
//       Caption = 'Profile Alert Instructions';
//       Subtype = Memo;
//     }
//     field(10046; Adx_ProfileIsAnonymous; Boolean)
//     {
//       ExternalName = 'adx_profileisanonymous';
//       ExternalType = 'Boolean';
//       Caption = 'Profile Is Anonymous';
//     }
//     field(10048; Adx_ProfileLastActivity; Datetime)
//     {
//       ExternalName = 'adx_profilelastactivity';
//       ExternalType = 'DateTime';
//       Caption = 'Profile Last Activity';
//     }
//     field(10049; adx_profilemodifiedon; Datetime)
//     {
//       ExternalName = 'adx_profilemodifiedon';
//       ExternalType = 'DateTime';
//       Caption = 'Profile Modified On';
//     }
//     field(10050; adx_PublicProfileCopy; BLOB)
//     {
//       ExternalName = 'adx_publicprofilecopy';
//       ExternalType = 'Memo';
//       Caption = 'Public Profile Copy';
//       Subtype = Memo;
//     }
//     field(10052; adx_identity_accessfailedcount; Integer)
//     {
//       ExternalName = 'adx_identity_accessfailedcount';
//       ExternalType = 'Integer';
//       Description = 'Shows the current count of failed password attempts for the contact.';
//       Caption = 'Access Failed Count';
//     }
//     field(10053; adx_identity_emailaddress1confirmed; Boolean)
//     {
//       ExternalName = 'adx_identity_emailaddress1confirmed';
//       ExternalType = 'Boolean';
//       Description = 'Determines if the email is confirmed by the contact.';
//       Caption = 'Email Confirmed';
//     }
//     field(10055; adx_identity_lastsuccessfullogin; Datetime)
//     {
//       ExternalName = 'adx_identity_lastsuccessfullogin';
//       ExternalType = 'DateTime';
//       Description = 'Indicates the last date and time the user successfully signed in to a portal.';
//       Caption = 'Last Successful Login';
//     }
//     field(10056; adx_identity_locallogindisabled; Boolean)
//     {
//       ExternalName = 'adx_identity_locallogindisabled';
//       ExternalType = 'Boolean';
//       Description = 'Indicates that the contact can no longer sign in to the portal using the local account.';
//       Caption = 'Local Login Disabled';
//     }
//     field(10058; adx_identity_lockoutenabled; Boolean)
//     {
//       ExternalName = 'adx_identity_lockoutenabled';
//       ExternalType = 'Boolean';
//       Description = 'Determines if this contact will track failed access attempts and become locked after too many failed attempts. To prevent the contact from becoming locked, you can disable this setting.';
//       Caption = 'Lockout Enabled';
//     }
//     field(10060; adx_identity_lockoutenddate; Datetime)
//     {
//       ExternalName = 'adx_identity_lockoutenddate';
//       ExternalType = 'DateTime';
//       Description = 'Shows the moment in time when the locked contact becomes unlocked again.';
//       Caption = 'Lockout End Date';
//     }
//     field(10061; adx_identity_logonenabled; Boolean)
//     {
//       ExternalName = 'adx_identity_logonenabled';
//       ExternalType = 'Boolean';
//       Description = 'Determines if web authentication is enabled for the contact.';
//       Caption = 'Login Enabled';
//     }
//     field(10063; adx_identity_mobilephoneconfirmed; Boolean)
//     {
//       ExternalName = 'adx_identity_mobilephoneconfirmed';
//       ExternalType = 'Boolean';
//       Description = 'Determines if the phone number is confirmed by the contact.';
//       Caption = 'Mobile Phone Confirmed';
//     }
//     field(10065; adx_identity_passwordhash; Text[128])
//     {
//       ExternalName = 'adx_identity_passwordhash';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'Password Hash';
//     }
//     field(10066; adx_identity_securitystamp; Text[100])
//     {
//       ExternalName = 'adx_identity_securitystamp';
//       ExternalType = 'String';
//       Description = 'A token used to manage the web authentication session.';
//       Caption = 'Security Stamp';
//     }
//     field(10067; adx_identity_twofactorenabled; Boolean)
//     {
//       ExternalName = 'adx_identity_twofactorenabled';
//       ExternalType = 'Boolean';
//       Description = 'Determines if two-factor authentication is enabled for the contact.';
//       Caption = 'Two Factor Enabled';
//     }
//     field(10069; adx_identity_username; Text[100])
//     {
//       ExternalName = 'adx_identity_username';
//       ExternalType = 'String';
//       Description = 'Shows the user identity for local web authentication.';
//       Caption = 'User Name';
//     }
//     field(10070; adx_ConfirmRemovePassword; Boolean)
//     {
//       ExternalName = 'adx_confirmremovepassword';
//       ExternalType = 'Boolean';
//       Description = '';
//       Caption = 'Confirm Remove Password';
//     }
//     field(10072; adx_identity_newpassword; Text[100])
//     {
//       ExternalName = 'adx_identity_newpassword';
//       ExternalType = 'String';
//       Description = '';
//       Caption = 'New Password Input';
//     }
//     field(10073; adx_preferredlcid; Integer)
//     {
//       ExternalName = 'adx_preferredlcid';
//       ExternalType = 'Integer';
//       Description = 'User’s preferred portal LCID';
//       Caption = 'Preferred LCID (Deprecated)';
//     }
//     field(10074; mspp_userpreferredlcid; Option)
//     {
//       ExternalName = 'mspp_userpreferredlcid';
//       ExternalType = 'Picklist';
//       Description = 'User’s preferred portal language';
//       Caption = 'Preferred Language';
//       InitValue = " ";
//       OptionMembers = " ", Arabic, "Basque-Basque", "Bulgarian-Bulgaria", "Catalan-Catalan", "Chinese-China", "Chinese-HongKongSAR", "Chinese-Traditional", "Croatian-Croatia", "Czech-CzechRepublic", "Danish-Denmark", "Dutch-Netherlands", English, "Estonian-Estonia", "Finnish-Finland", "French-France", "Galician-Spain", "German-Germany", "Greek-Greece", Hebrew, "Hindi-India", "Hungarian-Hungary", "Indonesian-Indonesia", "Italian-Italy", "Japanese-Japan", "Kazakh-Kazakhstan", "Korean-Korea", "Latvian-Latvia", "Lithuanian-Lithuania", "Malay-Malaysia", "Norwegian(Bokmål)-Norway", "Polish-Poland", "Portuguese-Brazil", "Portuguese-Portugal", "Romanian-Romania", "Russian-Russia", "Serbian(Cyrillic)-Serbia", "Serbian(Latin)-Serbia", "Slovak-Slovakia", "Slovenian-Slovenia", "Spanish(TraditionalSort)-Spain", "Swedish-Sweden", "Thai-Thailand", "Turkish-Türkiye", "Ukrainian-Ukraine", "Vietnamese-Vietnam";
//       OptionOrdinalValues = -1, 1025, 1069, 1026, 1027, 2052, 3076, 1028, 1050, 1029, 1030, 1043, 1033, 1061, 1035, 1036, 1110, 1031, 1032, 1037, 1081, 1038, 1057, 1040, 1041, 1087, 1042, 1062, 1063, 1086, 1044, 1045, 1046, 2070, 1048, 1049, 3098, 2074, 1051, 1060, 3082, 1053, 1054, 1055, 1058, 1066;
//     }
//     field(10078; sr_dateofbirth; Date)
//     {
//       ExternalName = 'sr_dateofbirth';
//       ExternalType = 'DateTime';
//       Description = 'Date of Birth';
//       Caption = 'Date of Birth';
//     }
//     field(10079; sr_instagramhandle; Text[100])
//     {
//       ExternalName = 'sr_instagramhandle';
//       ExternalType = 'String';
//       Description = 'Instagram Handle';
//       Caption = 'Instagram Handle';
//     }
//     field(10080; sr_driverslicenselegalidentificationnumber; Text[500])
//     {
//       ExternalName = 'sr_driverslicenselegalidentificationnumber';
//       ExternalType = 'String';
//       Description = 'Drivers License/Legal Identification Number';
//       Caption = 'Drivers License/Legal Identification Number';
//     }
//     field(10081; sr_ssntin; Text[100])
//     {
//       ExternalName = 'sr_ssntin';
//       ExternalType = 'String';
//       Description = 'SSN/TIN';
//       Caption = 'SSN/TIN';
//     }
//     field(10082; sr_licensecertificatenumber; Text[100])
//     {
//       ExternalName = 'sr_licensecertificatenumber';
//       ExternalType = 'String';
//       Description = 'License/Certificate Number (if applicable to profession):';
//       Caption = 'License/Certificate Number (if applicable)';
//     }
//     field(10083; sr_dolicenseeacceptnewclients; Boolean)
//     {
//       ExternalName = 'sr_dolicenseeacceptnewclients';
//       ExternalType = 'Boolean';
//       Description = 'Do Licensee accept new clients?';
//       Caption = 'Do Licensee accept new clients?';
//     }
//     field(10085; sr_licensecertificatenumberifapplicable; Text[100])
//     {
//       ExternalName = 'sr_licensecertificatenumberifapplicable';
//       ExternalType = 'String';
//       Description = 'License/Certificate Number (if applicable to profession)';
//       Caption = 'License/Certificate Number (if applicable)';
//     }
//     field(10086; sr_profession_licensee; Text[2000])
//     {
//       ExternalName = 'sr_profession_licensee';
//       ExternalType = 'String';
//       Description = 'Profession';
//       Caption = 'Profession';
//     }
//     field(10087; sr_businessname; Text[200])
//     {
//       ExternalName = 'sr_businessname';
//       ExternalType = 'String';
//       Description = 'Business Name (if applicable)';
//       Caption = 'Business Name (if applicable)';
//     }
//     field(10088; sr_authorizedepaymentstartdate; Datetime)
//     {
//       ExternalName = 'sr_authorizedepaymentstartdate';
//       ExternalType = 'DateTime';
//       Description = 'Authorized E-Payment Start Date';
//       Caption = 'Authorized E-Payment Start Date';
//     }
//     field(10089; sr_authorizedepaymentfrequency; Option)
//     {
//       ExternalName = 'sr_authorizedepaymentfrequency';
//       ExternalType = 'Picklist';
//       Description = 'Authorized E-Payment Frequency';
//       Caption = 'Authorized E-Payment Frequency';
//       InitValue = " ";
//       OptionMembers = " ", Weekly, Monthly, Quarterly, Yearly;
//       OptionOrdinalValues = -1, 874900000, 874900001, 874900002, 874900003;
//     }
//     field(10091; sr_authorizedepaymentamount; Decimal)
//     {
//       ExternalName = 'sr_authorizedepaymentamount';
//       ExternalType = 'Money';
//       Description = 'Authorized E-Payment Amount';
//       Caption = 'Authorized E-Payment Amount';
//     }
//     field(10092; sr_authorizedepaymentamount_Base; Decimal)
//     {
//       ExternalName = 'sr_authorizedepaymentamount_base';
//       ExternalType = 'Money';
//       ExternalAccess = Read;
//       Description = 'Value of the Authorized E-Payment Amount in base currency.';
//       Caption = 'Authorized E-Payment Amount (Base)';
//     }
//     field(10095; sr_docusignintegrationstatus; Option)
//     {
//       ExternalName = 'sr_docusignintegrationstatus';
//       ExternalType = 'Picklist';
//       Description = '';
//       Caption = 'Docusign Integration Status';
//       InitValue = Draft;
//       OptionMembers = Draft, ReadyToSend, ReadyToReSend, PendingSend, Sent, ErrorWhileSending, Completed;
//       OptionOrdinalValues = 874900000, 874900001, 874900002, 874900003, 874900004, 874900005, 874900006;
//     }
//     field(10097; parent_contactid; GUID)
//     {
//       ExternalName = 'parent_contactid';
//       ExternalType = 'Lookup';
//       Description = 'For internal use only';
//       Caption = 'parent_contactid';
//       TableRelation = "CRM Contact".ContactId;
//     }
//   }
// }