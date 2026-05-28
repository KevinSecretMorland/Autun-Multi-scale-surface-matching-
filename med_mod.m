function out = med_mod (a,b)

erreurs = mahal(a,b);
% Trier et récupérer les valeurs uniques
sorted_errors = sort(unique(erreurs));

% Calculer les écarts entre valeurs consécutives
diffs = diff(sorted_errors);

% Définir un seuil adaptatif basé sur la médiane des écarts
% seuil_adaptatif = median(diffs) * 0.5;  % Ajuste ce facteur si besoin
seuil_adaptatif = median(diffs);  % Ajuste ce facteur si besoin

% Vérifier si les écarts sont homogènes (faibles variations) = Discret
if std(diffs) < seuil_adaptatif
    % disp('Les valeurs sont discrètes → Utilisation du mode.');
    out = mode(erreurs);  % Mode pour les valeurs discrètes
else
    % disp('Les valeurs sont continues → Utilisation de la médiane.');
    out = median(erreurs);  % Médiane pour les valeurs continues
end