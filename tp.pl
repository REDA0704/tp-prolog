% === Partie 1 ===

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

% Exercice 1

% 1. couleur(X, rouge).
% 2. mange(lea, X).
% 3. mange(X, pomme).
% 4. couleur(X, jaune).

% === Partie 2 ===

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