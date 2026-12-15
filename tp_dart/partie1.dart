void main(){
//String titre="Fjallraven Backpack";
//double prix=109.95;
//int stock=12;
//bool enPromo=true;
//print("$titre : $prix € ($stock en stock)");

// PARTIE 1.2
var titre="Fjallraven Backpack";
var prix=109.95;// dart a déjà definit le type de prix 
var stock=12;
var enPromo=true;
//prix='cher'; erreur : dart a dejà assigner à prix le type double
print("$titre:$prix € ($stock) en stock");
//Exercice 1.3
const nomApp= "SunuMarket"; // valeur fixe déjà connu
const tauxFcfa= 655.957; // valeur fixe déjà connu
final dateCommande=DateTime.now();// dateCommande n'est connu qu'au moment de la compilation
// Exercice 1.4
var Prix =109.95;
print(" Prix : $Prix € soit ${(Prix * tauxFcfa).round()} FCFA");
 //Exercice 1.5 
 print
 ("""
==== SunuMarket ====
$titre
Prix:$Prix €
En promo: $enPromo
====================
""");

}