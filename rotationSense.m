function sens = rotationSense(P)
    % S'assurer que le polygone est fermé
    if ~isequal(P(1,:), P(end,:))
        P(end+1, :) = P(1, :);
    end

    % Calcul de l'aire signée (formule de Green / shoelace)
    s = 0;
    for i = 1:size(P,1)-1
        s = s + (P(i+1,1) - P(i,1)) * (P(i+1,2) + P(i,2));
    end

    % Détermination du sens
    if s > 0
        sens = 1; %horaire
    else
        sens = 0; %anti-horaire
    end
end