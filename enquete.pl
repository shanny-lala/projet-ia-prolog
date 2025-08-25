% Fichier: enquete.pl
% Auteur: Shanny RAHAJARASONY
% Description: Système expert basé sur Prolog pour une enquête policière.

% ---                   BASE DE FAITS (Knowledge Base)        ---

% Déclaration des types de crimes possibles
crime_type(assassinat).
crime_type(vol).
crime_type(escroquerie).

% Déclaration de tous les suspects impliqués
suspect(john).
suspect(mary).
suspect(alice).
suspect(bruno).
suspect(sophie).

% --- Faits spécifiques à chaque enquête (Regroupés par prédicat pour éviter les warnings) ---

% -- Tous les MOTIFS
has_motive(john, vol).
has_motive(mary, assassinat).
has_motive(bruno, assassinat).
has_motive(alice, escroquerie).
has_motive(sophie, escroquerie).

% -- Toutes les PRÉSENCES SUR LA SCÈNE
was_near_crime_scene(john, vol).
was_near_crime_scene(mary, assassinat).
was_near_crime_scene(bruno, assassinat).

% -- Toutes les EMPREINTES
has_fingerprint_on_weapon(john, vol).
has_fingerprint_on_weapon(mary, assassinat).

% -- Toutes les IDENTIFICATIONS PAR TÉMOIN
eyewitness_identification(bruno, assassinat).

% -- Toutes les TRANSACTIONS BANCAIRES
has_bank_transaction(alice, escroquerie).

% -- Toutes les FAUSSES IDENTITÉS
owns_fake_identity(sophie, escroquerie).


% ---                    BASE DE RÈGLES (Rule Base)           ---

% Règle pour le vol
is_guilty(Suspect, vol) :-
    has_motive(Suspect, vol),
    was_near_crime_scene(Suspect, vol),
    has_fingerprint_on_weapon(Suspect, vol).

% Règle pour l'assassinat
is_guilty(Suspect, assassinat) :-
    has_motive(Suspect, assassinat),
    was_near_crime_scene(Suspect, assassinat),
    (
        has_fingerprint_on_weapon(Suspect, assassinat) ;
        eyewitness_identification(Suspect, assassinat)
    ).

% Règle pour l'escroquerie
is_guilty(Suspect, escroquerie) :-
    has_motive(Suspect, escroquerie),
    (
        has_bank_transaction(Suspect, escroquerie) ;
        owns_fake_identity(Suspect, escroquerie)
    ).


% ---              PROGRAMME PRINCIPAL (Main Entry Point)     ---

main :-
    write('#####################################'), nl,
    write('#  LANCEMENT DU SYSTEME D\'ENQUETE  #'), nl,
    write('#####################################'), nl,
    crime_type(Crime),
    findall(Suspect, is_guilty(Suspect, Crime), Coupables),
    report_findings(Crime, Coupables),
    fail.
main :-
    nl, write('--- Fin de toutes les enquêtes ---'), nl.

report_findings(Crime, []) :-
    format('~n--- Enquête sur le crime : ~w ---~n', [Crime]),
    format('Aucun coupable trouvé pour ce crime.~n').
report_findings(Crime, [Coupable | Reste]) :-
    format('~n--- Enquête sur le crime : ~w ---~n', [Crime]),
    format('Le(s) suspect(s) suivant(s) est/sont déclaré(s) coupable(s) :~n'),
    print_list([Coupable | Reste]).

print_list([]).
print_list([Head | Tail]) :-
    format('  - ~w~n', [Head]),
    print_list(Tail).