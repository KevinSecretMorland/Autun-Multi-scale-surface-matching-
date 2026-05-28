% Détecter les triplets de points qui forment les pics et creux
function [triplets, types] = find_triplets(indices, x, y, pic_indices, creux_indices)
    triplets = [];
    types = {};
    n = length(indices);
    for i = 1:n
        idx = indices(i);
        % Ajouter les points précédents, actuels, et suivants
        prev_idx = mod(idx-2, length(x)) + 1;
        next_idx = mod(idx, length(x)) + 1;
        triplets = [triplets; x(prev_idx), y(prev_idx), x(idx), y(idx), x(next_idx), y(next_idx)];
        if ismember(idx, pic_indices)
            types = [types; 'Pic'];
        elseif ismember(idx, creux_indices)
            types = [types; 'Creux'];
        end
    end
end