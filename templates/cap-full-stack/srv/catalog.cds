using { aief } from '../db/schema';
@path: '/catalog'
service CatalogService @(requires: 'authenticated-user') {
  @readonly entity Products as projection on aief.Products;
}
annotate CatalogService.Products with @UI.LineItem: [
  { Value: ID }, { Value: name }, { Value: stock }
];
