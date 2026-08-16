class MockOrder {
  final String id;
  final String date;
  final String status;
  final int itemCount;
  final double total;

  const MockOrder({
    required this.id,
    required this.date,
    required this.status,
    required this.itemCount,
    required this.total,
  });
}

class MockOrders {
  MockOrders._();

  static const List<MockOrder> history = [
    MockOrder(id: 'KPN10234', date: '14 Aug 2026, 6:42 PM', status: 'Delivered', itemCount: 8, total: 412),
    MockOrder(id: 'KPN10198', date: '10 Aug 2026, 9:05 AM', status: 'Delivered', itemCount: 3, total: 165),
    MockOrder(id: 'KPN10122', date: '02 Aug 2026, 7:30 PM', status: 'Delivered', itemCount: 12, total: 780),
    MockOrder(id: 'KPN10054', date: '27 Jul 2026, 5:15 PM', status: 'Cancelled', itemCount: 2, total: 90),
  ];
}
