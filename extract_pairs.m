function pair_cells = extract_pairs(result_final)

% Extraire les colonnes des fragments
fragments1 = result_final(:, 4);
fragments2 = result_final(:, 5);
% Trouver toutes les paires uniques de fragments
unique_pairs = unique([fragments1, fragments2], 'rows');
num_pairs = size(unique_pairs, 1);
% Initialiser une cellule pour stocker les données de chaque paire
pair_cells = cell(num_pairs, 1);
% Remplir les cellules avec les données correspondantes
for i = 1:num_pairs
    frag1 = unique_pairs(i, 1);
    frag2 = unique_pairs(i, 2);
    % Trouver les lignes correspondant à cette paire
    mask = (fragments1 == frag1 & fragments2 == frag2);
    % Stocker les données complètes dans la cellule
    pair_cells{i} = result_final(mask, :);
end