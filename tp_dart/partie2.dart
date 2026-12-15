void main(){
  String? description;

  // sans valeur
  print("${description?.length}");
  print(description ?? 'Pas de description');
  // avec une valeur
  description = "coucou";
  print("${description?.length}");
  print(description ?? 'Pas de description');
  //Exercice 2.2
  double? note;
  print(note!=null ? " Note:$note/5 ":"Pas encore noté");

  note = 4.5;
print(note != null ? "Note : $note/5" : "Pas encore noté");
//Exercice 2.3 
//String? description;
print(description!.length);//Quand description vaut null, provoque une erreur à l'exécution
// et le programme plante.
description = "Un beau sac";
print(description!.length);// on peut utiliser ! si seulement on est sur que la variable n'est pas null

}