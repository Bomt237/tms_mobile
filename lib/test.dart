void main() {
  final rec = {
    'id': 1,
    'name': 'Voyage 1',
    'status': 'en_cours',
    'date_depart_prevue': '2024-01-18',
    'date_arrivee_prevue': '2024-01-19',
  };
  
  final voyageData = <String, dynamic>{
    'id': rec['id'] as int,
    'name': rec['name'] as String,
    'status': rec['status'] as String,
    'dateDepartPrevue': rec['date_depart_prevue'],
    'dateArriveePrevue': rec['date_arrivee_prevue'],
  };
  
  print(voyageData);
}