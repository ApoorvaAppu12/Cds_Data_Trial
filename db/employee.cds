namespace Cds_Data_Trial.Employee; 
using {cuid,managed} from '@sap/cds/common';
entity Employee: cuid,managed {
     firstName: String(20);     
     lastName: String(20) @mandatory;
     email: String(50);
     department: String(50);
     jobTitle: String(50);
     hireDate: Date;
    addresses : Composition of many EmployeeAddress
        on addresses.parent = $self;

    additionalInfo : Composition of one EmployeeAdditionalInfo
        on additionalInfo.parent = $self;
}

entity EmployeeAddress : cuid, managed {
    streetName  : String(50);
    city        : String(50);
    region      : String(50);
    country     : String(50);
    postalCode  : String(20);
    phoneNumber : String(20);

    parent : Association to Employee;
}

entity EmployeeAdditionalInfo : cuid, managed {
    gender          : String(20);
    dateOfBirth     : Date;
    bloodGroup      : String(10);
    emergencyContact: String(50);
    nationality     : String(50);
    maritalStatus   : String(20);

    parent : Association to Employee;
}

