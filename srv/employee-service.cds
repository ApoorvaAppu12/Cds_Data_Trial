using { Cds_Data_Trial as emp } from '../db/employee';

service EmployeeService @(requires:'any') {

    @odata.draft.enabled
    entity Employee as projection on emp.Employee;

    entity EmployeeAddress as projection on emp.EmployeeAddress;
    entity EmployeeAdditionalInfo as projection on emp.EmployeeAdditionalInfo;
}
