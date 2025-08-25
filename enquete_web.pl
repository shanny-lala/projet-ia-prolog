% Fichier: enquete_web.pl (Version avec interface de résultats moderne)
% Description: Système expert pour une enquête policière avec une interface web complète.

% --- Chargement des bibliothèques nécessaires ---

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/html_write)).

% --- Point d'entrée pour démarrer le serveur ---
start_server :-
    http_server(http_dispatch, [port(8000)]).

% --- Définition des "routes" de notre application web ---
:- http_handler('/', http_reply_file('index.html', []), []).
:- http_handler('/enquete', handler_enquete, []).


% ---                   BASE DE FAITS (Knowledge Base)        ---

crime_type(assassinat).
crime_type(vol).
crime_type(escroquerie).

suspect(john).
suspect(mary).
suspect(alice).
suspect(bruno).
suspect(sophie).

has_motive(john, vol).
has_motive(mary, assassinat).
has_motive(bruno, assassinat).
has_motive(alice, escroquerie).
has_motive(sophie, escroquerie).

was_near_crime_scene(john, vol).
was_near_crime_scene(mary, assassinat).
was_near_crime_scene(bruno, assassinat).

has_fingerprint_on_weapon(john, vol).
has_fingerprint_on_weapon(mary, assassinat).

eyewitness_identification(bruno, assassinat).
has_bank_transaction(alice, escroquerie).
owns_fake_identity(sophie, escroquerie).


% ---                    BASE DE RÈGLES (Rule Base)           ---

is_guilty(Suspect, vol) :-
    has_motive(Suspect, vol),
    was_near_crime_scene(Suspect, vol),
    has_fingerprint_on_weapon(Suspect, vol).

is_guilty(Suspect, assassinat) :-
    has_motive(Suspect, assassinat),
    was_near_crime_scene(Suspect, assassinat),
    (   has_fingerprint_on_weapon(Suspect, assassinat)
    ;   eyewitness_identification(Suspect, assassinat)
    ).

is_guilty(Suspect, escroquerie) :-
    has_motive(Suspect, escroquerie),
    (   has_bank_transaction(Suspect, escroquerie)
    ;   owns_fake_identity(Suspect, escroquerie)
    ).

% ---              Logique du Serveur Web (Web Handler)       ---

handler_enquete(Request) :-
    http_parameters(Request, [crime(CrimeAtom, [default('tous')])]),
    ( CrimeAtom == 'tous' ->
        findall(Crime-Suspects, (crime_type(Crime), findall(S, is_guilty(S, Crime), Suspects)), Results)
    ;
        findall(Suspect, is_guilty(Suspect, CrimeAtom), Coupables),
        Results = [CrimeAtom-Coupables]
    ),
    reply_html_page(
        [ title('Rapport d\'Enquête'),
          link([ rel('preconnect'), href('https://fonts.googleapis.com') ]),
          link([ rel('preconnect'), href('https://fonts.gstatic.com'), crossorigin ]),
          link([ href('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap'), rel('stylesheet') ]),
          style('
                :root {
                    --primary-color-start: #4a00e0; --primary-color-end: #8e2de2; --background-color: #f0f2f5;
                    --card-background: #ffffff; --text-color: #2c3e50; --light-text-color: #8492a6;
                    --shadow-color: rgba(0, 0, 0, 0.1); --border-color: #dfe6e9;
                }
                body {
                    font-family: "Poppins", sans-serif; background-color: var(--background-color); color: var(--text-color);
                    display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 20px 0;
                }
                .container {
                    background-color: var(--card-background); padding: 40px; border-radius: 20px;
                    box-shadow: 0 10px 30px var(--shadow-color); text-align: center; width: 100%; max-width: 550px;
                }
                .header { display: flex; align-items: center; justify-content: center; gap: 15px; margin-bottom: 20px; }
                .header h1, h2 { font-weight: 700; margin: 0; color: var(--primary-color-start); }
                .header .icon { width: 40px; height: 40px; color: var(--primary-color-end); }
                form { display: flex; flex-direction: column; gap: 20px; }
                label { font-weight: 600; color: var(--light-text-color); font-size: 14px; text-align: left; }
                .select-wrapper { position: relative; }
                select {
                    appearance: none; -webkit-appearance: none; width: 100%; padding: 15px; font-size: 16px;
                    border-radius: 10px; border: 1px solid var(--border-color); background-color: #fdfdfd; cursor: pointer;
                    font-family: "Poppins", sans-serif;
                }
                .select-wrapper::after {
                    content: "▼"; font-size: 14px; color: var(--primary-color-start); position: absolute;
                    right: 20px; top: 50%; transform: translateY(-50%); pointer-events: none;
                }
                button {
                    display: inline-flex; align-items: center; justify-content: center; gap: 10px; padding: 15px;
                    font-size: 16px; font-weight: 600; border-radius: 10px; border: none; color: white;
                    background-image: linear-gradient(45deg, var(--primary-color-start), var(--primary-color-end));
                    cursor: pointer; transition: all 0.3s ease; box-shadow: 0 4px 15px rgba(74, 0, 224, 0.3);
                }
                button:hover { transform: translateY(-3px); box-shadow: 0 7px 20px rgba(74, 0, 224, 0.4); }
                button .icon { width: 20px; height: 20px; }
                .divider { border: none; height: 1px; background-color: var(--border-color); margin: 40px 0; }
                .results-area { margin-bottom: 30px; text-align: left; }
                .crime-report { background-color: #f9f9f9; border: 1px solid var(--border-color); border-radius: 10px; padding: 20px; margin-bottom: 15px; }
                .crime-report h3 { margin: 0 0 10px 0; font-weight: 600; color: var(--text-color); }
                .culprits-list { list-style-type: none; padding-left: 0; margin: 0; }
                .culprits-list li { padding: 5px 0; border-bottom: 1px solid #eee; }
                .culprits-list li:last-child { border-bottom: none; }
                .no-culprits { font-style: italic; color: var(--light-text-color); }
          ')
        ],
        body([ div(class(container),
                   [ \report_header,
                     \results_to_html(Results),
                     hr([class(divider)]),
                     \new_enquete_form
                   ])
             ])
    ).

% --- Prédicats de Génération HTML (DCG) ---
report_header -->
    html(div(class(header), [
        svg([class(icon), xmlns('http://www.w3.org/2000/svg'), viewBox('0 0 24 24'), fill(currentColor)], path(d('M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-5 14H7v-2h7v2zm3-4H7v-2h10v2zm0-4H7V7h10v2z'))),
        h1('Rapport d\'Enquête')
    ])).

new_enquete_form -->
    html([
        h2('Nouvelle Enquête'),
        form([action('/enquete'), method(get)], [
            label([for('crime-select')], 'Choisir un autre crime à investiguer :'),
            div(class('select-wrapper'),
                select([name(crime), id('crime-select')], [
                    option([value(tous)], '-- Tous les crimes --'),
                    option([value(assassinat)], 'Assassinat'),
                    option([value(vol)], 'Vol'),
                    option([value(escroquerie)], 'Escroquerie')
                ])
            ),
            button([type(submit)], [
                 svg([class(icon), xmlns('http://www.w3.org/2000/svg'), viewBox('0 0 24 24'), fill(currentColor)], path(d('M15.5 14h-.79l-.28-.27a6.5 6.5 0 0 0 1.48-5.34c-.47-2.78-2.79-5-5.59-5.34a6.505 6.505 0 0 0-7.27 7.27c.34 2.8 2.56 5.12 5.34 5.59a6.5 6.5 0 0 0 5.34-1.48l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z'))),
                 span('Relancer l\'enquête')
            ])
        ])
    ]).

results_to_html(Results) -->
    html(div(class('results-area'), \crime_reports(Results))).

crime_reports([]) --> [].
crime_reports([Crime-Coupables | T]) -->
    html(div(class('crime-report'), [
        h3(['Crime: ', \capitalize(Crime)]),
        \guilty_list_to_html(Coupables)
    ])),
    crime_reports(T).

guilty_list_to_html([]) --> html(p(class('no-culprits'), 'Aucun coupable trouvé.')).
guilty_list_to_html(Coupables) --> html(ul(class('culprits-list'), \list_items(Coupables))).

list_items([]) --> [].
list_items([H|T]) --> html(li(H)), list_items(T).

capitalize(Atom) -->
    {
        atom_chars(Atom, [First|Rest]),
        char_type(FirstUpper, to_upper(First)),
        atom_chars(Out, [FirstUpper|Rest])
    },
    html(Out).