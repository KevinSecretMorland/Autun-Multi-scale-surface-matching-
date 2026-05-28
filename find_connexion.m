function[pt_out] = find_connexion(patch_f1, patch_f2, thresh, dx, dy)

    pt_patch_1 = [];
    pt_patch_2 = [];
    idx_p1 = [];
    idx_p2 = [];
    results = [];
    pt_out = [];

    if(isempty(thresh) == 1)
        thresh = 0.1;
    end

    if(isempty(dx) == 1)
        dx = 0;
    end

    if(isempty(dy) == 1)
        dy = 0;
    end
    
    for p1 = 1 : length(patch_f1)
        pt_patch_1 = [pt_patch_1;patch_f1{2,p1}{1,1}(1,:)];
    end
    for p2 = 1 : length(patch_f2)
        pt_patch_2 = [pt_patch_2;patch_f2{2,p2}{1,1}(1,:)];
    end

    pt_patch_1(:,1) = pt_patch_1(:,1)+dx;
    pt_patch_1(:,2) = pt_patch_1(:,2)+dy;

    distance_matrix = pdist2(pt_patch_1,pt_patch_2);
    
    [min_distances, min_indices] = min(distance_matrix, [], 2);

    for i = 1:size(patch_f1,2)
        results = [results;i, min_indices(i), min_distances(i)];
    end
    
    a = sortrows(results,3);
    
    y = a(:,3);
    % Dérivée
    dy = diff(y);
    % Valeur absolue des changements
    change = abs(dy);
    % Détection des gros changements
    threshold = mean(change) + thresh*std(change);
    transition_idx = find(change > threshold);
    % Affichage
    figure;
    plot(y,'b');
    hold on;
    plot(transition_idx, y(transition_idx), ...
    'ro', 'MarkerSize',8, 'LineWidth',2);
    title('Transitions détectées');
    legend('Courbe','Transitions');
    
    for i = 1 : transition_idx(1)
        idx_p1 = [idx_p1;vertcat(pt_patch_1(a(i,1),:))];
        idx_p2 = [idx_p2;pt_patch_2(a(i,2),:)];
        pt_out = [pt_out; a(i,1), a(i,2), a(i,3)];
    end
    
    pt_out = sortrows(pt_out,1);
    pt_out = pt_out(1:length(pt_out)-1,:);
    
    figure
    hold on
    scatter(pt_patch_1(:,1),pt_patch_1(:,2),'.r')
    scatter(idx_p1(:,1), idx_p1(:,2),'.g')

    scatter(pt_patch_2(:,1),pt_patch_2(:,2),'.b')
    scatter(idx_p2(:,1), idx_p2(:,2),'.g')
    
end

