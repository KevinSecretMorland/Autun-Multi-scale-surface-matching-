function [X1, X2, X3, pdf, best_iso, proportions_inside, proportions_outside] = akde_class(data_class, begin, step, final)

    [n,d] = size(data_class);
    ng = 20; % Nombre de points dans la grille
    MAX = max(data_class,[],1);
    MIN = min(data_class,[],1);
    scaling = MAX - MIN;
    % Créer une grille 3D
    [X1,X2,X3] = meshgrid(MIN(1):scaling(1)/(ng-1):MAX(1),...
    MIN(2):scaling(2)/(ng-1):MAX(2),...
    MIN(3):scaling(3)/(ng-1):MAX(3));
    grid = reshape([X1(:),X2(:),X3(:)],ng^d,d); % Points pour le calcul du noyau
    pdf = akde(data_class,grid); % Appliquer KDE sur la classe '1'
    pdf = reshape(pdf, size(X1)); % Reshape pour correspondre à la grille

    % Boucle sur chaque valeur d'iso calculée
    k = 0; 
    % for iso = [iso_values(1):iso_values(2):iso_values(3)]
    
    % proportions_inside = zeros(1,abs(final-begin)/step);
    % proportions_outside = zeros(1,abs(final-begin)/step);

    proportions_inside = zeros(1,round(1/(abs(final-begin/step))));
    proportions_outside = zeros(1,round(1/(abs(final-begin/step))));
    
    for iso = begin:step:final
    % iso = iso_values(k);
    % Calculer l'isocontour
    k = k+1;
    iso_surf = isosurface(X1, X2, X3, pdf, iso);
    split_patch = splitFV(iso_surf);
    % Vérifier combien de points sont à l'intérieur ou à l'extérieur de l'isosurface
    if(~isempty(split_patch))
        % in_iso = inpolygon(data_class(:,1), data_class(:,2), split_patch(1).vertices(:,1), split_patch(1).vertices(:,2));
        in_iso = in_polyhedron(split_patch(1),data_class);
        % Calcul des proportions
        proportion_inside = sum(in_iso) / n;
        proportion_outside = 1 - proportion_inside;
        % Stocker les proportions
        proportions_inside(1,k) = proportion_inside;
        proportions_outside(1,k) = proportion_outside;
    
        proportions_inside(2,k) = iso;
        proportions_outside(2,k) = iso;
    end
    % Afficher l'isosurface
    % isosurface(X1, X2, X3, pdf, iso), view(3), alpha(.3), box on, hold on, colormap cool;
    end
    % Trouver la meilleure valeur d'iso (celle qui maximise la proportion à l'intérieur)
    [~, best_iso_idx] = max(proportions_inside(1,:));
    % best_iso = proportions_inside(2,best_iso_idx);
    best_iso = [];
    
   