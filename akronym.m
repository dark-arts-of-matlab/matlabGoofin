clc; clear; close all;

% Uživatel zadá větu
sentence = input('Zadej větu: ', 's');

% Rozdělí větu na slova
words = strsplit(lower(sentence));

% Inicializace prázdného akronymu
acronym = '';

% Projde všechna slova
for i = 1:length(words)
    w = words{i};
    % Ignoruj prázdné a krátká slova jako 'a', 'the', 'of'
    if isempty(w) || any(strcmp(w, {'a','the','of'}))
        continue;
    end
    % Vezmi první písmeno a přidej ho do akronymu
    acronym = [acronym, upper(w(1))];
end

% Výsledek
fprintf('Akronym: %s\n', acronym);
