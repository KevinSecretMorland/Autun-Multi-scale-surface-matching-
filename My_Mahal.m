function d =  My_Mahal(data1, data2)

%Data normlization
if(length(data1) ~= length(data2))
    size_cut = min(length(data1),length(data2));    
    data1 = data1(1:size_cut);
    data2 = data2(1:size_cut);       
end


% Concaténation pour former une matrice de données
data = [data1, data2]';

% Calcul de la matrice de covariance
covMatrix = cov(data);

% Calcul de la distance de Mahalanobis
d = sqrt((data1 - data2)' * inv(covMatrix) * (data1 - data2));