function[fig1_pc,fig2_pc,f1,f2,GT] = create_synth_2(n_couches,rayon,nombre_de_sommets,add_noise)

    % Paramètres
    % nombre_de_sommets = 400; % Changer le nombre de sommets pour obtenir une forme plus complexe
    % rayon = 1; % Rayon du polygone
    % n_couches = 10;
    
    %fig1_pc = pointCloud.empty;
    %fig2_pc = pointCloud.empty;
    
    fig1_pc = [];
    fig2_pc = [];

    f1 = [];
    f2 = [];

    z = 0;

    nombre_de_sommets_cass = 90;
    % Trouver un point aléatoire pour la cassure
    indice_cassure = randi([round(nombre_de_sommets / 4), round(3 * nombre_de_sommets / 4)]);

    % Générer les sommets du polygone
    angles = linspace(0, 2 * pi, nombre_de_sommets); % Utilisation du bon nombre de sommets
    x = rayon * cos(angles);
    y = rayon * sin(angles);
    % Ajouter un bruit aléatoire aux sommets
    bruit_amplitude = 0.02 / 3.5; % Changer l'amplitude du bruit pour varier la forme

    for i = 1 : n_couches
        z = z + 0.048;
        
        % Générer les sommets du polygone
        angles = linspace(0, 2 * pi, nombre_de_sommets); % Utilisation du bon nombre de sommets
        x = rayon * cos(angles);
        y = rayon * sin(angles);
        % Ajouter un bruit aléatoire aux sommets
        bruit_amplitude = 0.02 / 3.5; % Changer l'amplitude du bruit pour varier la forme

        x = x + bruit_amplitude * randn(1, nombre_de_sommets);
        y = y + bruit_amplitude * randn(1, nombre_de_sommets);
        
        % Diviser le polygone en deux parties pour simuler la cassure
        x1 = x(1:indice_cassure); % Coordonnées x du premier morceau
        y1 = y(1:indice_cassure); % Coordonnées y du premier morceau
        x2 = x(indice_cassure:end); % Coordonnées x du deuxième morceau
        y2 = y(indice_cassure:end); % Coordonnées y du deuxième morceau
      
        % Deux points 2D
        point2 = [x1(1), y1(1)]; % Exemple de coordonnées du premier point
        point1 = [x2(1), y2(1)]; % Exemple de coordonnées du deuxième point

        % Génération des valeurs x pour la plage en fonction de la distance
        x_cass = linspace(point1(1), point2(1), nombre_de_sommets_cass);
        
        % Calcul de la fonction sinusoïdale correspondante
        y_cass = linspace(point1(2), point2(2), nombre_de_sommets_cass);
        % 
        
        % Calcul de la distance entre les deux points (vecteur)
        dx = point2(1) - point1(1);
        dy = point2(2) - point1(2);
        distance = sqrt(dx^2 + dy^2);
        
        % Génération de la courbe sinusoïdale perpendiculaire à la ligne entre (x1, y1) et (x2, y2)
        amplitude_sin = 0.02; % Amplitude de la sinusoïde
        frequence_sin = 5; % Fréquence de la sinusoïde
        t = linspace(0, 1, nombre_de_sommets_cass); % Paramètre normalisé
        sinusoidal_perturbation = amplitude_sin * sin(2 * pi * frequence_sin * t);
        
        % Direction perpendiculaire au vecteur entre les deux points
        perp_dx = -dy / distance; % Composante x du vecteur perpendiculaire
        perp_dy = dx / distance;  % Composante y du vecteur perpendiculaire
        
        % Appliquer la perturbation sinusoïdale
        x_bruite = x_cass + sinusoidal_perturbation .* perp_dx;
        y_bruite = y_cass + sinusoidal_perturbation .* perp_dy;
        
        % Ajouter un bruit aléatoire aux sommets
        x_bruite = x_bruite + bruit_amplitude * randn(1, nombre_de_sommets_cass);
        y_bruite = y_bruite + bruit_amplitude * randn(1, nombre_de_sommets_cass);
        
        flip_temp = flip([x_bruite',y_bruite',linspace(z,z,length(x_bruite))']);

        f1 = [f1;[x1',y1',linspace(z,z,length(x1))'];[x_bruite',y_bruite',linspace(z,z,length(x_bruite))'];[x1(1),y1(1),z]];
        % f2 = [f2;[x2',y2',linspace(z,z,length(x2))'];flip([x_bruite',y_bruite',linspace(z,z,length(x_bruite))']);[x2(1),y2(1),z]];
        f2 = [f2;flip([x_bruite',y_bruite',linspace(z,z,length(x_bruite))']);[x2',y2',linspace(z,z,length(x2))'];[flip_temp(1,1),flip_temp(1,2),z]];

        fig1_pc = [fig1_pc,pointCloud([[x1',y1',linspace(z,z,length(x1))'];[x_bruite',y_bruite',linspace(z,z,length(x_bruite))'];[x1(1),y1(1),z]])];
        fig2_pc = [fig2_pc,pointCloud([flip([x_bruite',y_bruite',linspace(z,z,length(x_bruite))']);[x2',y2',linspace(z,z,length(x2))'];[flip_temp(1,1),flip_temp(1,2),z]])];
        
        if (i == 1)
            [~, locf1] = ismember([x_bruite',y_bruite'], f1(:,1:2), 'rows');
            [~, locf2] = ismember([x_bruite',y_bruite'], f2(:,1:2), 'rows');
        end
    end

    

    GT = [locf1,locf2];
    % % Tracé de la courbe sinusoïdale rotatée et décalée
    % figure
    % % Afficher les deux morceaux du caillou cassé avec plot
    % plot(x1, y1, 'b', 'LineWidth', 2); % Afficher la cassure du premier morceau en bleu
    % hold on; % Garder la figure active pour ajouter les points du deuxième morceau
    % plot(x2, y2, 'r', 'LineWidth', 2); % Afficher la cassure du deuxième morceau en rouge
    % % Configurer l'affichage
    % title('Simulation de la cassure dun morceau de caillou avec cassure centrale sinusoïdale bruitée');
    % xlabel('Coordonnée X');
    % ylabel('Coordonnée Y');
    % legend('Premier morceau', 'Deuxième morceau', 'Cassure centrale');
    % plot(x_bruite, y_bruite);
    % title('Courbe sinusoïdale entre les deux points avec taille ajustée');
    % xlabel('Axe X');
    % ylabel('Axe Y');
end