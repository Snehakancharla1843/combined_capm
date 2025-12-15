@cds.external : true
service Northwind {

  entity Products {
    key ProductID   : Integer;
    ProductName     : String;
    UnitPrice       : Decimal(10,2);
    UnitsInStock    : Integer;
    Discontinued    : Boolean;
  };

}
