class Product {
  final String id;
  final String name;
  final String sku;
  final double price;
  final String category;
  final int minOrder;

  const Product({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.category,
    required this.minOrder,
  });
}

final List<Product> products = [
  const Product(id: '1', name: 'Industrial Steel Wire Rope', sku: 'SWR-450', price: 129.99, category: 'Industrial', minOrder: 10),
  const Product(id: '2', name: 'Bulk Office Paper A4', sku: 'PAP-001', price: 24.50, category: 'Office', minOrder: 50),
  const Product(id: '3', name: 'Heavy Duty Pallet Jack', sku: 'PJ-2000', price: 449.00, category: 'Warehouse', minOrder: 1),
  const Product(id: '4', name: 'Safety Gloves Pack', sku: 'SG-100', price: 89.00, category: 'Safety', minOrder: 20),
  const Product(id: '5', name: 'LED Warehouse Lighting', sku: 'LED-W40', price: 199.00, category: 'Lighting', minOrder: 5),
  const Product(id: '6', name: 'Industrial Hand Soap 5L', sku: 'SOAP-5L', price: 34.99, category: 'Cleaning', minOrder: 10),
  const Product(id: '7', name: 'Steel Shelving Unit', sku: 'SH-6T', price: 289.00, category: 'Warehouse', minOrder: 2),
  const Product(id: '8', name: 'Bulk Packaging Tape', sku: 'TAPE-72', price: 18.75, category: 'Packaging', minOrder: 24),
  const Product(id: '9', name: 'Industrial Respirator', sku: 'RESP-N95', price: 156.00, category: 'Safety', minOrder: 10),
  const Product(id: '10', name: 'Forklift Battery 48V', sku: 'BAT-48V', price: 1200.00, category: 'Industrial', minOrder: 1),
];
