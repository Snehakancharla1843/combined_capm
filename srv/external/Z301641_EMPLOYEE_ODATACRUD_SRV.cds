/* checksum : b492eeaf142e3e80dc3ed32d2cf3d42d */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.supported.formats : 'atom json xlsx'
service Z301641_EMPLOYEE_ODATACRUD_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity EMPLOYEE_LISTSet {
    @sap.unicode : 'false'
    @sap.label : 'Employee Id'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Empid : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'Employee Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Empname : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Employee Department'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Dept : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Employee Location'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Location : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Employee Salary'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Salary : Integer not null;
  };
};

