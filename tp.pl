% === Exercice 1 ===

% Faits
couleur(pomme, rouge).
couleur(ballon, bleu).
couleur(citron, jaune).
couleur(carotte, orange).
couleur(banane, jaune).

mange(romain, pomme).
mange(lea, citron).
mange(sarah, pomme).
mange(bob, carotte).
mange(claire, banane).
mange(lea, banane).

% 1. couleur(X, rouge).
% 2. mange(lea, X).
% 3. mange(X, pomme).
% 4. couleur(X, jaune).

% === Exercice 2 ===

% X aime Y si X mange Y
aime(X, Y) :- mange(X, Y).

type(banane,fruit).
type(pomme,fruit).
type(carotte,légume).


%1
aime_fruit(Personne) :- mange(Personne, Fruit), type(Fruit, fruit).

%2
meme_couleur(X, Y) :- couleur(X, Couleur), couleur(Y, Couleur).

%3
aiment_la_meme_chose(A, B) :- mange(A, X), mange(B, X).

%?- aime_fruit(romain).
%?- meme_couleur(banane, citron).
%?- aiment_la_meme_chose(claire, lea).

% === Exercice 3 ===

% Exemple donné dans le cours
% H = tête de liste, T = reste de la liste

[H|T] = [1,2,3].
% Donne : H = 1, T = [2,3]

longueur([], 0).
longueur([_|T], N) :-
    longueur(T, N1),
    N is N1 + 1.

/*
1. La règle longueur est récursive : elle s'appelle elle-même sur le reste de la liste jusqu'à atteindre la liste vide, 
  dont la longueur est 0. Elle ajoute ensuite 1 à chaque retour, ce qui donne le nombre total d'éléments.

2.
?- longueur([a,b,c], N).      // Donne : N = 3
?- longueur([], N).           // Donne : N = 0
?- longueur([1,2,3,4,5], N).  // Donne : N = 5


3.
"_" est une variable anonyme : elle représente le premier élément de la liste, dont la valeur n'est pas utile pour calculer la longueur.
*/

% === Exercice 4 ===