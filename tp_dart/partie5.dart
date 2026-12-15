double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;
final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 10 / 100;
    case 'TABASKI':
      return sousTotal * 20 / 100;
    case 'SUNU5':
      return 5;
    default:
      print("Code promo invalide");
      return 0;
  }
}
void main(){
//Exercice 5.1 : Badge de prix
String badgePrix(double prix) {
  if (prix < 20) {
    return "Petit prix";
  } else if (prix < 100) {
    return "Prix moyen";
  } else {
    return "Premium";
  }
}
  

  // parcours du catalogue 
  for (var p in catalogue) {
    print("${p['title']} : ${badgePrix(p['price'])}");
  }

// Exercice 5.2 
  print("les frais de livraison  avec  30€ sont ${fraisLivraison(30)}");
  print("les frais  de livraison avec  120€ sont ${fraisLivraison(120)}");
  // Exercice 5.3
  // 1. Boucle for 
  for (int i = 0; i < catalogue.length; i++) {
    print("${i + 1}. ${catalogue[i]['title']}");
  }

  // 2. Boucle for-in : compter les produits dont la note est >= 4
  int nbBienNotes = 0;
  for (var p in catalogue) {
    if (p['rating'] >= 4) {
      nbBienNotes++;
    }
  }
  print("Produits >=4  : $nbBienNotes");

  // 3. Boucle while : le stock
  int stock = 5;
  while (stock >= 2) {
    stock = stock - 2;
    print("Stock restant : $stock");
  }
  print("Rupture de stock");
  //EXERCICE 5.4
  print("EXERCICE 5.4");
  print(reductionPromo('BIENVENUE', 100));  
print(reductionPromo('TABASKI', 304.85));
print(reductionPromo('SUNU5', 100)); 
print(reductionPromo('ABC', 100));

}








