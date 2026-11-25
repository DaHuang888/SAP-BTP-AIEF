const assert = require('node:assert/strict');
const test = require('node:test');
const cds = require('@sap/cds');

test('Catalog publishes a read-only, authenticated OData entity', async () => {
  const model = await cds.load('*');
  assert.equal(model.definitions.CatalogService['@requires'], 'authenticated-user');
  assert.equal(model.definitions['CatalogService.Products']['@readonly'], true);
  assert.ok(model.definitions['CatalogService.Products'].elements.stock);
});
