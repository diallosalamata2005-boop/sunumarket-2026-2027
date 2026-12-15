const tauxFcfa = 655.957;

final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];

double totalLigne(double prix, int quantite) => prix * quantite;
int convertirEnFcfa(double prix) => (prix * tauxFcfa).round();
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;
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

// --- partie 6 ---
Map<String, dynamic>? trouverProduit(int id) {
  for (var p in catalogue) {
    if (p['id'] == id) {
      return p;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print("Produit introuvable");
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  int? quantite = panier[idProduit];
  if (quantite == null) return;
  if (quantite <= 1) {
    panier.remove(idProduit);
  } else {
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier) {
  double total = 0;
  panier.forEach((id, quantite) {
    final produit = trouverProduit(id);
    if (produit != null) {
      total += totalLigne(produit['price'], quantite);
    }
  });
  return total;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print("==== Reçu SunuMarket ====");
  panier.forEach((id, quantite) {
    final produit = trouverProduit(id);
    if (produit != null) {
      double ligne = totalLigne(produit['price'], quantite);
      print("${produit['title']} x$quantite : ${ligne.toStringAsFixed(2)} €");
    }
  });

  double st = sousTotal(panier);
  double reduction = codePromo != null ? reductionPromo(codePromo, st) : 0;
  double apresReduction = st - reduction;
  double livraison = fraisLivraison(apresReduction);
  double total = apresReduction + livraison;
  String texteLivraison = livraison == 0 ? "offerte" : "${livraison.toStringAsFixed(2)} €";

  print("Sous-total : ${st.toStringAsFixed(2)} €");
  if (codePromo != null) {
    print("Réduction ($codePromo) : -${reduction.toStringAsFixed(2)} €");
  }
  print("Livraison : $texteLivraison");
  print("Total : ${total.toStringAsFixed(2)} € soit ${convertirEnFcfa(total)} FCFA");
  print("=========================");
}

void main() {
  Map<int, int> panier = {};

  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2, quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5);    
  retirerDuPanier(panier, 5);
  ajouterAuPanier(panier, 42);
  afficherRecu(panier, codePromo: 'TABASKI');
    // Bonus 
  print("\n--- 3 produits les moins chers ---");
  var copie = [...catalogue];
  copie.sort((a, b) => a['price'].compareTo(b['price']));

  for (var p in copie.take(3)) {
    print("${p['title']} : ${p['price'].toStringAsFixed(2)} €");
  }
}