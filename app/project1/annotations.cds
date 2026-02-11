using EmployeeService as service from '../../srv/employee-service';
annotate service.Employee with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'firstName',
                Value : firstName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'lastName',
                Value : lastName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'email',
                Value : email,
            },
            {
                $Type : 'UI.DataField',
                Label : 'department',
                Value : department,
            },
            {
                $Type : 'UI.DataField',
                Label : 'jobTitle',
                Value : jobTitle,
            },
            {
                $Type : 'UI.DataField',
                Label : 'hireDate',
                Value : hireDate,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Employee Details',
            ID : 'EmployeeDetails',
            Target : '@UI.FieldGroup#EmployeeDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Employee Adress',
            ID : 'EmployeeAdress',
            Target : 'addresses/@UI.LineItem#EmployeeAdress',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'firstName',
            Value : firstName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'lastName',
            Value : lastName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'email',
            Value : email,
        },
        {
            $Type : 'UI.DataField',
            Label : 'department',
            Value : department,
        },
        {
            $Type : 'UI.DataField',
            Label : 'jobTitle',
            Value : jobTitle,
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : addresses.parent.firstName,
            Label : 'firstName',
        },
        {
            $Type : 'UI.DataField',
            Value : addresses.parent.lastName,
            Label : 'lastName',
        },
        {
            $Type : 'UI.DataField',
            Value : addresses.parent.department,
            Label : 'department',
        },
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.LineItem #tableView : [
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
    UI.FieldGroup #EmployeeDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.bloodGroup,
                Label : 'bloodGroup',
            },
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.dateOfBirth,
                Label : 'dateOfBirth',
            },
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.emergencyContact,
                Label : 'emergencyContact',
            },
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.gender,
                Label : 'gender',
            },
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.maritalStatus,
                Label : 'maritalStatus',
            },
            {
                $Type : 'UI.DataField',
                Value : additionalInfo.nationality,
                Label : 'nationality',
            },
            {
                $Type : 'UI.DataField',
                Value : addresses.phoneNumber,
                Label : 'phoneNumber',
            },
        ],
    },
);

annotate service.EmployeeAddress with @(
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            ID : 'GeneralInformation',
            Target : '@UI.FieldGroup#GeneralInformation',
        },
    ],
    UI.FieldGroup #GeneralInformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : city,
                Label : 'city',
            },
            {
                $Type : 'UI.DataField',
                Value : country,
                Label : 'country',
            },
            {
                $Type : 'UI.DataField',
                Value : postalCode,
                Label : 'postalCode',
            },
            {
                $Type : 'UI.DataField',
                Value : region,
                Label : 'region',
            },
            {
                $Type : 'UI.DataField',
                Value : streetName,
                Label : 'streetName',
            },
        ],
    },
    UI.LineItem #EmployeeAdress : [
        {
            $Type : 'UI.DataField',
            Value : city,
            Label : 'city',
        },
        {
            $Type : 'UI.DataField',
            Value : country,
            Label : 'country',
        },
        {
            $Type : 'UI.DataField',
            Value : postalCode,
            Label : 'postalCode',
        },
        {
            $Type : 'UI.DataField',
            Value : region,
            Label : 'region',
        },
        {
            $Type : 'UI.DataField',
            Value : streetName,
            Label : 'streetName',
        },
    ],
);

