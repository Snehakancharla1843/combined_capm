// using Z301641_EMPLOYEE_ODATACRUD_SRV from './external/Z301641_EMPLOYEE_ODATACRUD_SRV.cds';
// using { Northwind as nw } from './external/Northwind.cds';

// service Z301641_EMPLOYEE_ODATACRUD_SRVSampleService {

//   @readonly
//   entity EMPLOYEE_LISTSet
//     as projection on Z301641_EMPLOYEE_ODATACRUD_SRV.EMPLOYEE_LISTSet
//   {
//     key Empid,
//         Empname,
//         Dept,
//         Location,
//         Salary
//   };

// }

// service NorthwindService @(path:'/odata/v4/nw') {

//   @readonly
//   entity Products
//     as projection on nw.Products;

// }

using Z301641_EMPLOYEE_ODATACRUD_SRV from './external/Z301641_EMPLOYEE_ODATACRUD_SRV.cds';
using { Northwind as nw } from './external/Northwind.cds';
using { viastoryboard.db } from '../db/schema';

service Z301641_EMPLOYEE_ODATACRUD_SRVSampleService {
  @readonly
  entity EMPLOYEE_LISTSet
    as projection on Z301641_EMPLOYEE_ODATACRUD_SRV.EMPLOYEE_LISTSet;
}

service NorthwindService @(path:'/odata/v4/nw') {
  
//   @(odata.draft.enabled:true,
//   restrict:[
//     {grant :'*', 'Adminrole'}])
  entity Products as projection on nw.Products;
}

service CustomCapm @(path:'/odata/custom/students'){

    entity Students as projection on db.Students;

    

}

