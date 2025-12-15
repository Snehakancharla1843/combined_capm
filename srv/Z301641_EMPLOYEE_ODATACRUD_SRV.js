// const cds = require('@sap/cds');

// module.exports = async (srv) => 
// {        
//     // Using CDS API      
//     const Z301641_EMPLOYEE_ODATACRUD_SRV = await cds.connect.to("Z301641_EMPLOYEE_ODATACRUD_SRV"); 
//       srv.on('READ', 'EMPLOYEE_LISTSet', req => Z301641_EMPLOYEE_ODATACRUD_SRV.run(req.query)); 
// }

const cds = require("@sap/cds");

module.exports = async function () {
  // SAP remote
  const s4 = await cds.connect.to("Z301641_EMPLOYEE_ODATACRUD_SRV");

  // Northwind remote (must be in cds.requires)
  const nw = await cds.connect.to("Northwind");

  // SAP entity
  if (this.entities?.EMPLOYEE_LISTSet) {
    this.on("READ", "EMPLOYEE_LISTSet", (req) => s4.run(req.query));
  }

  // Northwind entity exposed by your NorthwindService
  if (this.entities?.Products) {
    this.on("READ", "Products", (req) => nw.run(req.query));
  }
};
