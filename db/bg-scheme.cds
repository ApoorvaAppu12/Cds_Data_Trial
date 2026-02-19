using cuid from '@sap/cds/common';
namespace bg;

entity BoardGames: cuid{
  name:             String(120);
  price:            Decimal(15,2);
  players:          String(60);
  playTimeMinutes:  Integer;
  ageRating:        String(20);
}

entity Files: cuid{
    fileName:String(120);
    fileType:String   @Core.IsMediaType;
    content: LargeBinary @Core.MediaType : fileType
                         @Core.AcceptableMediaTypes: ['application/vnd.openxmlformats-officedocument.spreadsheetml.sheet']
                         @Core.ContentDisposition.Filename:fileName;
}