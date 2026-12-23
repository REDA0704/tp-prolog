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
somme([], 0).
somme(Liste, Résultat) :-
    Liste = [H|T],
    somme(T,X),
    Résultat is H + X.

%?- somme([1,2,3], S).  //S = 6.
%?- somme([], S).       //S = 0.


% === Exercice 5 ===
homme(pierre).
homme(luc).
homme(andre).

femme(marie).
femme(sara).

parent(pierre, luc).
parent(marie, luc).
parent(andre, pierre).
parent(sara, marie).
parent(sara, pierre).

%1.
pere(P, E) :- parent(P, E), homme(P).
%pere(pierre,luc).  //true

%2.
mere(M, E) :- parent(M, E), femme(M).
%mere(marie,luc).  //true

%3.
grand_parent(GP, E) :- parent(GP,X) , parent(X,E).
%grand_parent(andre,luc).  //true

%4.
ancetre(A, E) :- parent(A,E).
ancetre(A, E) :- parent(A,X) , ancetre(X,E). 
%ancetre(sara,luc).  //true

%5.
frere_ou_soeur(A, B) :- parent(X,A), parent(X,B), A \= B. 
%frere_ou_soeur(pierre,marie). //true

% === Exercice 6 ===
/*
?- grand_parent(sara, luc).//true
?- ancetre(andre, luc).    //true
?- frere_ou_soeur(luc, X). //false
*/

% === Exercice 7 ===
membre(X, [X|_]).
membre(X, Liste) :- Liste = [_|T] , membre(X, T).

/*
?- membre(3, [1,2,3]).
true.

?- membre(X, [1,2,3]).
X = 1 ;
X = 2 ;
X = 3.
*/


% === Exercice 8 ===
max_liste([X], X).
max_liste(Liste, Max) :- Liste = [H|T] , max_liste(T,M) ,( H>=M -> Max = H ; Max = M).
%?- max_liste([1,2,200,3,100], X).  //X = 200 