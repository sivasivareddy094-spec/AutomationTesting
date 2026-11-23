permissionset 50990 "SalonCRMTableAccess"
{
    Access = Public;
    Assignable = true;
    Caption = 'Salon CRM Table Access';

    Permissions =
        tabledata "SalesVirtualTable" = RIMD,
        table "SalesVirtualTable" = X,
        tabledata "schooltable" = RIMD,
        table "schooltable" = X,
        tabledata "Practice Virtual Table" = RIMD,
        table "Practice Virtual Table" = X,
        tabledata "Vendor VR Table" = RIMD,
        table "Vendor VR Table" = X,
        tabledata "customerdetails" = RIMD,
        table "customerdetails" = X,
        tabledata "Employee Virtual Table" = RIMD,
        table "Employee Virtual Table" = X,
        tabledata "Test Agreement VR Table" = RIMD,
        table "Test Agreement VR Table" = X,
        tabledata "Edit Delete Transactions Queue" = RIMD,
        table "Edit Delete Transactions Queue" = X,
        tabledata "Journal Auto Posting Priority" = RIMD,
        table "Journal Auto Posting Priority" = X,
        tabledata "Licensee" = RIMD,
        table "Licensee" = X,
        tabledata "Power Auto Mate Flow" = RIMD,
        table "Power Auto Mate Flow" = X,
        tabledata "Unapplied CLE Buffer" = RIMD,
        table "Unapplied CLE Buffer" = X,
        tabledata "Charge Payment Payload" = RIMD,
        table "Charge Payment Payload" = X,
        tabledata "Frequency Mapping Setup" = RIMD,
        table "Frequency Mapping Setup" = X;
}
