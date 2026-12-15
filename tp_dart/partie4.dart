const tauxFcfa = 655.957;
double totalLigne(double prix, int quantite){
  return prix * quantite;
}
int convertirEnFcfa(double prix)=> (prix * tauxFcfa).round();
String formaterPrix(double montant, {String devise = '€', int decimales 
= 2}){
return "${montant.toStringAsFixed(decimales) } $devise";

}
double appliquerRemise({required double prix, double pourcentage = 10}){
  return prix -prix * pourcentage /100;
}
 
String messageBienvenue(String prenom, [String? ville]){
   String v=ville !=null ? " de $ville":"";
   return " Bienvenue sur SunuMarket, $prenom$v !";
}
void main(){
// Exercice 4.1 : Total d'une ligne de panier
print ("Total :  ${totalLigne(22.3, 3).toStringAsFixed(2)} €");
//Exercice 4.2 : Fonction fléchée
print("Conversion en CFA : ${convertirEnFcfa(109.95)}");
// Exercice 4.3 : Paramètres nommés avec valeur par défaut
print("Montant : ${formaterPrix(22.3)}");
print("Montant : ${formaterPrix(14628, devise: 'FCFA', decimales: 0)}");
// Exercice 4.4 : Le mot-clé required
print("Remise : ${appliquerRemise(prix: 64.0).toStringAsFixed(2)}");
print("Remise : ${appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2)}");
//appliquerRemise();// erreur car le prix est obligatoire
//Exercice 4.5 : Paramètre positionnel optionnel
print(messageBienvenue("Awa"));
print(messageBienvenue("Awa","Thies"));
// Exercice 4.6 : Fonctions anonymes et fonctions en argument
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
var moins100=catalogue.where((c)=>c['price']<100);
for (var c in moins100) {
  print(c['title']);
  
}
var majuscule=catalogue.map((c)=>c['title'].toUpperCase());
print(majuscule.toList());
// FOLD TOTAL
var total = catalogue.fold<double>(0.0, (somme, p) => somme + p['price']);
print("${total.toStringAsFixed(2)} €");
// FOLD PRIX MOYEN
var totalmoy = catalogue.fold<double>(0.0, (somme, p) => somme + p['price']);
var moyenne = total / catalogue.length;

print("Valeur totale : ${totalmoy.toStringAsFixed(2)} €");
print("Prix moyen : ${moyenne.toStringAsFixed(2)} €");
//  une fonction de filtre qui reçoit le critère en argument 
List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  return produits.where(critere).toList();
}
// Les produits de la catégorie "electronics"
var electronics = filtrer(catalogue, (p) => p['category'] == 'electronics');
for (var p in electronics) {
  print(p['title']);
}

print("produits dont la note est >= 4");
var bienNotes = filtrer(catalogue, (p) => p['rating'] >= 4);
for (var p in bienNotes) {
  print(p['title']);
}
}