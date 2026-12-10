const Map<String, String> towns = {
  'YDE': 'Yaounde',
  'DLA': 'Douala',
  'BDA': 'Bamenda',
  'BUE': 'Buea',
};

String? findTown(String code) {
  return towns[code];
}

void main() {
  print(findTown('YDE') ?? 'Unknown town');

  print(findTown('DLA') ?? 'Unknown town');

  print(findTown('XYZ') ?? 'Unknown town');
}