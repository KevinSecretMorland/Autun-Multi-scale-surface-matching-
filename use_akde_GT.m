function use_akde_GT(smote)

outsmote = readmatrix(smote);
data=[outsmote(:,1),outsmote(:,2),outsmote(:,3)]; % Données 3D
class=outsmote(:,4); % Classes correspondantes (0 ou 1)
% Filtrer uniquement les données de classe 1
data_class0 = data(class == 0, :);
data_class1 = data(class == 1, :);


% [X1_0, X2_0, X3_0, pdf_0, best_iso_0, proportions_inside_0, proportions_outside_0] = akde_class(data_class0,0.001,0.001,0.31);
% [X1_1, X2_1, X3_1, pdf_1, best_iso_1, proportions_inside_1, proportions_outside_1] = akde_class(data_class1,0,0.1,40);

[X1_0, X2_0, X3_0, pdf_0, ~, proportions_inside_0, proportions_outside_0] = akde_class(data_class0,1e-11,1e-3,1e-3);
[X1_1, X2_1, X3_1, pdf_1, ~, proportions_inside_1, proportions_outside_1] = akde_class(data_class1,1e-11,1e-3,1e-3);
% best_iso_0 = 0.229;
% best_iso_1 = 6;

best_iso_0 = 0.0000000001;
best_iso_1 = 0.000000001;

iso_0 = isosurface(X1_0, X2_0, X3_0, pdf_0, best_iso_0);
iso_1 = isosurface(X1_1, X2_1, X3_1, pdf_1, best_iso_1);
% iso_1 = splitFV(iso_1(1));

% Afficher tous les points et l'isosurface pour la meilleure valeur d'iso
figure;
scatter3(data_class0(:,1), data_class0(:,2), data_class0(:,3), 'b.'); % Points de la classe '1'
hold on;
scatter3(data_class1(:,1), data_class1(:,2), data_class1(:,3), 'r.'); % Points de la classe '1'
a = patch(isosurface(X1_0, X2_0, X3_0, pdf_0, best_iso_0)); view(3), alpha(.3), box on;
b = patch(iso_1);view(3), alpha(.3), box on;
set(a, 'FaceColor', 'red', 'EdgeColor', 'none');
set(b, 'FaceColor', 'blue', 'EdgeColor', 'none');
xlabel('K');
ylabel('N');
zlabel('P');
legend('class = 0', 'class = 1', 'iso class = 0', 'iso class = 1');
title(['Best Isosurface with class = 0 at iso = ', num2str(best_iso_0) ' and Isosurface with class = 1 at iso = ', num2str(best_iso_1)]);

% Tracer les courbes de proportion en fonction de iso
figure;
plot(proportions_inside_0(2,:),proportions_inside_0(1,:), '-o', 'DisplayName', 'Inside Proportion');
hold on;
plot(proportions_outside_0(2,:),proportions_outside_0(1,:), '-x', 'DisplayName', 'Outside Proportion');
xlabel('Iso Value');
ylabel('Proportion');
legend;
title('Proportion of points inside and outside the kernel for data = 0');

figure;
plot(proportions_inside_1(2,:),proportions_inside_1(1,:), '-o', 'DisplayName', 'Inside Proportion');
hold on;
plot(proportions_outside_1(2,:),proportions_outside_1(1,:), '-x', 'DisplayName', 'Outside Proportion');
xlabel('Iso Value');
ylabel('Proportion');
legend;
title('Proportion of points inside and outside the kernel for data = 1');


I0 = isosurface(X1_0, X2_0, X3_0, pdf_0, best_iso_0);
I1 = isosurface(X1_1, X2_1, X3_1, pdf_1, best_iso_1);
save('I0_NGT.mat', '-struct', 'I0');
save('I1_NGT.mat', '-struct', 'I1');