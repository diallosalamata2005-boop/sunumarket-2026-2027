void main(){
List<String> categories = ['electronics', 'jewelery', "men's clothing", 
"women's clothing"];
print(categories.length);
print(categories.first);
print(categories.last);
categories.add('alimentation');
print(categories.contains('jewelery'));
categories.remove("women's clothing");
print(categories);
//Exercice 3.2 
Map<String, dynamic> produit = {
  'id': 1,
  'title': 'Fjallraven Backpack',
  'price': 109.95,
  'category': "men's clothing",
  'rating': 3.9,
};
  print(produit['title']);
  print(produit['price']);

 
  produit['price'] = 99.95;
  produit['stock'] = 12;

  print(produit.containsKey('description'));

  produit.forEach((cle, valeur) {
    print('$cle -> $valeur');
  });
//Exercice 3.3
final List<Map<String, dynamic>> catalogue = [
{'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': 
"men's clothing", 'rating': 3.9},
{'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': 
"men's clothing", 'rating': 4.1},
{'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': 
"men's clothing", 'rating': 4.7},
{'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 
'jewelery', 'rating': 4.6},
{'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
{'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

  int numero = 1;
  for (var p in catalogue) {
    print('$numero. ${p['title']} : ${p['price'].toStringAsFixed(2)} €');
    numero++;
  }
// Exercice 3.4
  final nouveautes = [
    {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
    {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
  ];

  List<Map<String, dynamic>> catalogueComplet = [...nouveautes, ...catalogue];
  print(catalogueComplet.length); 


}