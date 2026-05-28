
synth = false;
out_bench = "New_out_benchmark_bench.csv";

% ratio = [];
Dir = '/Users/kevin/Documents/plot code/';
Dir2 = '/Users/kevin/DocumentsLocal/PCL/GT/';
outbenchmark = readmatrix(out_bench);
data=[outbenchmark(:,4),outbenchmark(:,8),outbenchmark(:,10),outbenchmark(:,12),outbenchmark(:,13),outbenchmark(:,1),outbenchmark(:,2)]; % Données 3D
% data=[outbenchmark(:,4),outbenchmark(:,8),outbenchmark(:,10),outbenchmark(:,13),outbenchmark(:,14),outbenchmark(:,1),outbenchmark(:,2)]; % Données 3D

filenames = dir('/Users/kevin/DocumentsLocal/PCL/GT/GT*');
for i = 1 : 4
GT{i} = readmatrix([Dir2 filenames(i).name]);
end

data = data(~isnan(data(:,1)),:);
% kernel0 = load("I0.mat");
% kernel1 = load("I1_1.mat");
kernel1 = load("I1_NGT.mat");

% 
if (synth)
    GT_flip = [1:90;2:91]';
    N_model = 6;
    GT = cell(1,N_model/2);
    for i = 1 : N_model/2
        GT{i} = load([Dir 'GT_synth_2/GT_fig_' num2str(i) '_ajusted_synth.csv']);
    end
end

kernel1.faces = fliplr(kernel1.faces); 
% in_iso_0 = inpolygon(data(:,1), data(:,2), kernel0.vertices(:,1), kernel0.vertices(:,2));
% in_iso_1 = inpolygon(data(:,1), data(:,2), kernel1.vertices(:,1), kernel1.vertices(:,2));
% in_iso_0 = in_polyhedron(kernel0,data(:,1:3));
in_iso_1 = inpolyhedron(kernel1,data(:,1:3));

result_final = data(in_iso_1,:);
result_final_0 = data(~in_iso_1,:);
% final_ratio = {};
% ecarts_pourcentages = zeros(result_final(end,4)-1,result_final(end,4));
% for i = 1 : result_final(end,4)
%     ratio = [];
%     for j = 1 : max(result_final(:,5))
%         if(i~=j)
%             find_val = min(result_final(result_final(:,4) == i & result_final(:,5) == j,1:3));
%             if(isempty(find_val))
%                 find_val = ones(1,3)*nan;
%             end
%             ratio = [ratio;(find_val),i, j];
%         end
%     end
%     final_ratio{i} = ratio;
% 
%     test = cell.empty;
%     test_chaine = double.empty;
%     for k = 1 : result_final(end,4)
%         for l = 1 : result_final(end,4)
%             out_test = result_final(result_final(:,4) == k & result_final(:,5) == l,:);
%             if(~isempty(out_test))
%                 test = [test,{out_test}];
%                 test_chaine = [test_chaine,pourcentage_similarite_tolerance(out_test(:,6),out_test(:,7),1)];
%             end
%         end
%     end
% 
%     % Nombre de lignes
%     n = size(ratio, 1);
%     % Initialiser une matrice pour stocker les écarts globaux
%     ecarts_totaux = zeros(n, 1);
%     % Boucle sur chaque ligne pour calculer l'écart global avec toutes les autres lignes
%     for j = 1 : n
%     % Ligne courante
%         ligne_courante = ratio(j, :);
%         % Calculer l'écart avec toutes les autres lignes
%         if(any(isnan(ligne_courante(:,1:2))))
%             ecarts_totaux(j) = 0;
%         else
%             ecarts = abs(ratio(:,1:3) - ligne_courante(:,1:3));
%             % Calculer l'écart global (somme des écarts)
%             ecart_total = sum(sum(ecarts,'omitnan')) - sum(ecarts(j,:)); % Exclure la ligne courante elle-même
%             % Stocker cet écart total
%             ecarts_totaux(j) = ecart_total;
%         end
%     end
%     % Normaliser les écarts globaux pour que leur somme soit égale à 100
%         ecarts_pourcentages(:,i) = (ecarts_totaux / sum(ecarts_totaux)) * 100;
% end

% data = readmatrix('result_final.csv');
% Extraire les colonnes des fragments

% fragments1 = result_final(:, 4);
% fragments2 = result_final(:, 5);
% % Trouver toutes les paires uniques de fragments
% unique_pairs = unique([fragments1, fragments2], 'rows');
% num_pairs = size(unique_pairs, 1);
% % Initialiser une cellule pour stocker les données de chaque paire
% pair_cells = cell(num_pairs, 1);
% % Remplir les cellules avec les données correspondantes
% for i = 1:num_pairs
%     frag1 = unique_pairs(i, 1);
%     frag2 = unique_pairs(i, 2);
%     % Trouver les lignes correspondant à cette paire
%     mask = (fragments1 == frag1 & fragments2 == frag2);
%     % Stocker les données complètes dans la cellule
%     pair_cells{i} = result_final(mask, :);
% end

pair_cells = extract_pairs(result_final);
pair_cells_0 = extract_pairs(result_final_0);

% for k = 1 : length(pair_cells)
%     remove_idx = [];
%     for l = 1 : size(pair_cells{k},1)
% 
%         if(numel(pair_cells{k}(:,6) - pair_cells{k}(l,6)) - nnz(pair_cells{k}(:,6) - pair_cells{k}(l,6))>1)
%             remove_idx = [remove_idx;l,pair_cells{k}(l,6)];
%         end
%     end
%     if(~isempty(remove_idx))
%         [~,idx] = min(sum(pair_cells{k}(remove_idx(:,1),1:3),2));
%         remove_idx(idx,:) = [];
%         pair_cells{k}(remove_idx(1,1),:) = [];
%     end
% end

coherence = zeros(length(pair_cells)-2,1);
for p = 1 : length(pair_cells)
    coherence(p,:) = mean(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7)));
    if(~isnan(coherence(p)) & length(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))) > 2)
        if(coherence(p) ~= 0)           
            % % coherence(p,:) = 100-(mean((abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))))/(max(abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))))))*100);
            assemb = abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7)));
            % mu = mean(assemb); % Moyenne des valeurs
            % sigma = std(assemb); % Écart-type des valeurs
            % epsilon = 1e-6; % Petite valeur pour éviter la division par 0
            % 
            % coherence(p,:) = max(0, 100 * (1 - (sigma / (mu + epsilon))));

            mu = mean(assemb); % Moyenne des valeurs
            mad_value = mean(abs(assemb - mu)); % Écart absolu moyen
            epsilon = 1e-6; % Petite valeur pour éviter la division par 0
            
            coherence(p) = max(0, 100 * (1 - (mad_value / (mu + epsilon))));
        else
            coherence(p) = 100;
        end
    else
        coherence(p,:) = 0;
    end
end

if(synth)
    for i = 1 : length(pair_cells)
        for j = 1 : 2 : N_model+1
            if(all(pair_cells{i}(1,[4,5]) == [j,j+1]))
                Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{(j+1)/2}) == [1,1],2))) / length(GT{(j+1)/2})) * 100];
                % Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{(j+1)/2}) == [1,1],2)))) / length(result_final) * 100)];
            elseif(all(pair_cells{i}(1,[4,5]) == [j+1,j]))
                Percentage_GT(j+1,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT_flip) == [1,1],2))) / length(GT_flip)) * 100];
                % Percentage_GT(j+1,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(((sum(all(ismember(pair_cells{i}(:,[6,7]),GT_flip) == [1,1],2)))) / length(result_final) * 100)];
    
            else
                False_pos(i,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),(length(pair_cells{i}(:,6))/length(result_final))*100];
            end
        end
    end
end

GT_name = [];
for i = 1 : length(GT)
    GT_name = [GT_name;GT{i}(1,2),GT{i}(1,3)];
end

if(~synth)
    for i = 1 : length(pair_cells)
        for j = 1 : 4
            if(all(pair_cells{i}(1,[4,5]) == GT_name(j,:)))
                Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2,end,:)) == [1,1],2))) / length(GT{i}(2,end,:))) * 100];
                % Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{(j+1)/2}) == [1,1],2)))) / length(result_final) * 100)];
            % elseif(all(pair_cells{i}(1,[4,5]) == [j+1,j]))
            %     Percentage_GT(j+1,:) =
            %     [pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2,end,:)) == [1,1],2))) / length(GT{j}(2,end,:))) * 100]; %INVERSE
            % Percentage_GT(j+1,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(((sum(all(ismember(pair_cells{i}(:,[6,7]),GT_flip) == [1,1],2)))) / length(result_final) * 100)];
            else
                False_pos(i,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),(length(pair_cells{i}(:,6))/length(result_final))*100];
            end
        end
    end
end

figure
stem(ecarts_pourcentages(:))
hold on
for i = 1 : result_final(end,4)-1 : length(ecarts_pourcentages(:))
xline(i,'r')
end
%  % Données
% A = [8.1298, 1.8398e-14, 0.00054642;
% 8.1250, 26.8130, 0.0043383;
% 8.1029, 25.1540, 0.0040815;
% 8.1449, 26.6370, 0.0047481;
% 8.1723, 27.5050, 0.0040881];
% % Nombre de lignes
% n = size(A, 1);
% % Initialiser une matrice pour stocker les écarts globaux
% ecarts_totaux = zeros(n, 1);
% % Boucle sur chaque ligne pour calculer l'écart global avec toutes les autres lignes
% for i = 1:n
% % Ligne courante
% ligne_courante = A(i, :);
% % Calculer l'écart avec toutes les autres lignes
% ecarts = abs(A - ligne_courante);
% % Calculer l'écart global (somme des écarts)
% ecart_total = sum(sum(ecarts)) - sum(ecarts(i,:)); % Exclure la ligne courante elle-même
% % Stocker cet écart total
% ecarts_totaux(i) = ecart_total;
% end
% % Normaliser les écarts globaux pour que leur somme soit égale à 100
% ecarts_pourcentages = (ecarts_totaux / sum(ecarts_totaux)) * 100;
% % Trouver la ligne avec le pourcentage le plus élevé (bonne réponse)
% [~, indice_bonne_reponse] = max(ecarts_pourcentages);
% % Afficher les résultats
% fprintf('La bonne réponse est la ligne %d.\n', indice_bonne_reponse);
% fprintf('Les pourcentages décart global normalisés pour chaque ligne (somme = 100%%) sont :\n');
% disp(ecarts_pourcentages);

% Afficher tous les points et l'isosurface pour la meilleure valeur d'iso
% figure;
% scatter3(data(:,1), data(:,2), data(:,3), 'b.'); % Points de la classe '1'
% hold on;
% patch('faces',kernel0.faces,'vertices',kernel0.vertices(:,1:2),'facevertexcdata',kernel0.vertices(:,3),'facecolor','interp','edgecolor','none') ; 
% colorbar
% patch('faces',kernel1.faces,'vertices',kernel1.vertices(:,1:2),'facevertexcdata',kernel1.vertices(:,3),'facecolor','interp','edgecolor','none') ; 
% colorbar
% view(3);
% alpha(0.3); % Rendre l'isosurface semi-transparente
% box on;
% xlabel('Xcorr curves');
% ylabel('Xcorr normals');
% zlabel('Xcorr peaks');
% legend('Data from Benchmark', 'iso class = 0', 'iso class = 1');
% title(['Using kernel from GT to Benchmark']);

