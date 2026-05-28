function[dist_cat] = corr_patch_2(patch_f1, k1, patch_f2, k2, resolution, idx_patch_f2, mean_gap_f1, mean_gap_f2, Normales, pt_parent, pt_child, Pics, GT_file, learning, parent, child, synth)

% Données réelles
    poly1 = polyshape();
    poly2 = polyshape();
    for i = 1 : length(pt_parent)
        % 
        if(synth)
            poly1(i) = polyshape(pt_parent{i}(:,1:2),'Simplify',false);
            poly2(i) = polyshape(pt_child{i}(:,1:2),'Simplify',false);
            % poly1(i) = polyshape(pt_parent(i).Location(:,1:2),'Simplify',false);
            % poly2(i) = polyshape(pt_child(i).Location(:,1:2),'Simplify',false);
        else
            poly1(i) = polyshape(pt_parent(i).Location(:,1:2),'Simplify',false);
            poly2(i) = polyshape(pt_child(i).Location(:,1:2),'Simplify',false);
        end
    end

    % Préallocation des tailles maximales possibles
    maxLength_f1 = max(cellfun(@(x) size(x,1), patch_f1(2,:)));

    Par_f1 = cell(1,length(patch_f1));
    Normalf1 = cell(1,length(patch_f1));

    Par_f2 = cell(1,length(patch_f2)-size(patch_f1{1,1},2));
    Normalf2 = cell(1,length(patch_f2)-size(patch_f1{1,1},2));

    picsf2 = cell(1,length(patch_f2)-size(patch_f1{1,1},2));

    Par_f1_temp = NaN(maxLength_f1, 5);
    Normalf1_temp = NaN(maxLength_f1, size(patch_f1{1,1},2));
    
    % distance = 0.1; % Modifier cette valeur selon vos besoins

    if(learning)
        if(synth)
            GT = GT_file;
        else
            % GT = readtable(['/home/secret/Documents/test_workstation/plot code/GT/' GT_file]);%GT True pieces
            GT = readtable(['/Users/kevin/DocumentsLocal/PCL/GT_2/' GT_file]);%GT True piece
            % GT(:,2) = length(patch_f2)-GT(:,2);
            % GT.Var2 = flip(GT.Var2);
            GT = GT(2:length(GT.Var1)-resolution,:);
        end
    end
        for i = 1 : length(patch_f1)
             % Réinitialisation pour chaque k
            Par_f1_temp(:) = NaN;
            Normalf1_temp(:) = NaN;

             % Vectorisation des opérations internes
           
            for j = 1 : size(patch_f1{2,i},1)
                idx_patch_1 = vertcat(patch_f1{2,i}{j,:});
                Pratt = CircleFitByPratt(unique(idx_patch_1(:,1:2),'rows'));

                % vecteur = Pratt(1:2) -  mean(idx_patch_1(:,1:2));
                % % Normalisation du vecteur pour obtenir la direction
                % direction = vecteur / norm(vecteur);
                % % Distance que vous souhaitez entre point2 et le 3ème point             
                % % Calcul du 3ème point
                % Pratt(1:2) = mean(idx_patch_1(:,1:2)) + distance * direction;

                [Global_normf1,~] = normalvector(unique(idx_patch_1(:,1:2),'rows'));

                radial_vec = -(mean(unique(idx_patch_1(:,1:2),'rows')) - Pratt(1:2));
                if dot(Global_normf1, radial_vec) > 0
                    Global_normf1 = -Global_normf1; % Inverser si l'orientation est incorrecte
                end

                in = isinterior(poly1(j),mean(idx_patch_1(:,1))+radial_vec(1)*(1/Pratt(3)*0.1),mean(idx_patch_1(:,2))+radial_vec(2)*(1/Pratt(3)*0.1)) * 2 - 1; % -1 si true, 1 si false

                [~, Norm_deg_f1] = angle_norm(Global_normf1,patch_f1{4,i}((j*2)-1:j*2,:));
    
                Pratt = [Pratt(1), Pratt(2), (Pratt(3) * in)];
                dist_points = sum(mean_gap(unique(idx_patch_1(:,1:2),'rows')));
                gap_points_f1 = mean_gap(unique(idx_patch_1(:,1:2),'rows'));
                Par_f1_temp(j,:) = [Pratt, dist_points/mean_gap_f1, gap_points_f1];
                Normalf1_temp(j,:) = Norm_deg_f1;
            end
            Par_f1{1,i} = Par_f1_temp;
            Normalf1{1,i} = Normalf1_temp;
        end

        for i = 1 : length(patch_f2)-size(patch_f1{1,1},2)
            Par_f2_temp = NaN(maxLength_f1, 5); 
            Normalf2_temp = NaN(maxLength_f1, size(patch_f1{1,1},2));

            % patchf2 = patch_f2(:,j:size(patch_f1{1,k},2)+j-1); %!!!!!!!!!!!!!!!!!
            normf2 = Normales(:,i:size(patch_f1{4,1},2)+i-1);
            picsf2{1,i} = Pics(:,i:size(patch_f1{5,1},2)+i-1);
            idx_patch_2 = idx_patch_f2(:,i:size(patch_f1{1,1},2)+i-1);
            patch = patch_f2(:,i:size(patch_f1{1,1},2)+i-1);

            for j = 1 : size(idx_patch_2,1)
                
                idx_temp = vertcat(idx_patch_2{j,:});
                % Pratt = CircleFitByPratt(flip(unique(idx_temp(:,1:2),'rows'),1));
                Pratt = CircleFitByPratt((unique(idx_temp(:,1:2),'rows')));

                
                % vecteur = Pratt(1:2) -  mean(idx_temp(:,1:2));
                % % Normalisation du vecteur pour obtenir la direction
                % direction = vecteur / norm(vecteur);
                % % Distance que vous souhaitez entre point2 et le 3ème point             
                % % Calcul du 3ème point
                % Pratt(1:2) = mean(idx_temp(:,1:2)) + distance * direction;

                [Global_normf2,~] = normalvector(unique(idx_temp(any(~isnan(idx_temp),2),1:2),'rows'));

                radial_vec = -(mean(unique(idx_temp(:,1:2),'rows')) - Pratt(1:2));
                if dot(Global_normf2, radial_vec) > 0
                    Global_normf2 = -Global_normf2; % Inverser si l'orientation est incorrecte
                end

                in = isinterior(poly2(j),mean(idx_temp(:,1))+radial_vec(1)*(1/Pratt(3)*0.1),mean(idx_temp(:,2))+radial_vec(2)*(1/Pratt(3)*0.1)) * 2 - 1; % -1 si true, 1 si false

                [~, Norm_deg_f2] = angle_norm(Global_normf2,normf2((j*2)-1:j*2,:));

                Pratt = [Pratt(1),Pratt(2),(Pratt(3).*in)];
                dist_points = sum(mean_gap(unique(idx_temp(:,1:2),'rows')));
                gap_points_f2 = mean_gap(unique(idx_temp(:,1:2),'rows'));
                Par_f2_temp(j,:) = [Pratt, dist_points/mean_gap_f2, gap_points_f2];
                Normalf2_temp(j,:) = Norm_deg_f2;                  
            end
            Par_f2{1,i} = Par_f2_temp;
            Par_f2{2,i} = patch;
            Normalf2{1,i} = Normalf2_temp;
        end
        
        dist_cat = [];
        % corr_p_temp = zeros(size(Par_f1{1},1),1); % Préallocation pour la corrélation

        % Pics_f1 = cell(size(Par_f1{1},1),1);


        for i = GT.Var1(1) : length(Par_f1)
           % % %
            % idx = 0;


            if(learning)
                dist_patch = zeros(length(Par_f2),15);
            else
                dist_patch = zeros(length(Par_f2),14);
            end
            
            % Par_f1_curve = Par_f1{i}(:,3) - abs(mean(Par_f1{i}(:,3)));
            % Par_f1_length = mean(Par_f1{i}(:,4));
            Normal_f1 = Normalf1{i};
            Normal_f1(isnan(Normal_f1)) = mean(mean(Normal_f1,2,'omitnan'),'omitnan');
            % Normal_f1_2 = Normalf1{i}(4,~isnan(Normalf1{i}(4,:)));

            % for ring = 1 : size(Par_f1{1},1)
            %     Pics_f1(ring,:) = {[patch_f1{5,i}{ring,:}]};
            % end
            

            for j = 1 : length(Par_f2)
                % idx = idx+1;
                % Pics_f1 = cell(size(Par_f1{1},1),1);

                GlobalPError_temp = zeros(size(Par_f1{1},1),1);
                LocalPError_temp = zeros(size(Par_f1{1},1),1);


                for ring = 1 : size(Par_f1{1},1)

                    Pics_f1 = [patch_f1{5,i}{ring,:}];
                    pics_f1_temp = Pics_f1;
                    pics_f2_temp = cell2mat(picsf2{j}(ring,:));
                    
                    if(any(~isnan(pics_f2_temp)) && any(~isnan(pics_f1_temp)))
                        % Taille minimale
                        A = pics_f1_temp(~isnan(pics_f1_temp));
                        B = (pics_f2_temp(~isnan(pics_f2_temp)));
                        n = min(size(A,2), size(B,2));              
                        A = A(:,1:n);        
                        B = B(:,1:n);

                        A = zscore(A');
                        B = zscore(B');
                        [coeff, score, latent] = pca(A);
                        % garder 95% variance
                        cumvar = cumsum(latent)/sum(latent);
                        k = find(cumvar > 0.95,1);
                        XA = score(:,1:k);
                        [coeff, score, latent] = pca(B);
                        % garder 95% variance
                        cumvar = cumsum(latent)/sum(latent);
                        k = find(cumvar > 0.95,1);
                        XB = score(:,1:k);
                        D = mahal(-XB, XA);
                        D = sort(D,'ascend');
                
                        GlobalPError_temp(ring) = prctile(D,10);
                        % GlobalPError_temp(ring) = median(D(1:length(D/2)));

                        % [coeff, score, ~, ~, explained] = pca(A');
                        % garder 95% variance
                        % k = find(cumsum(explained) > 95, 1);
                        % X_pca = score(:,1:k);
                        % Y_pca = (Y - mean(X)) * coeff(:,1:k);
                        % C = cov(A);
                        % lambda = 1e-3;
                        % C = C + lambda * eye(size(C));
                        % GlobalPError_temp(ring) = mean(diag(pdist2(-B',A','mahalanobis'))); 
                        % GlobalPError_temp(ring) = HausdorffDist(pics_f1_temp(~isnan(pics_f1_temp))',(-flip(pics_f2_temp(~isnan(pics_f2_temp)),2)'));
                        % GlobalPError_temp(ring) = HausdorffDist(A',B',[],[],"mean");   
                        % GlobalPError_temp(ring) = sqrt(sum(A'+B').^2);
                        % LocalPError_temp(ring) = mode(My_Mahal(pics_f1_temp(~isnan(pics_f1_temp))',-(pics_f2_temp(~isnan(pics_f2_temp)))'));
                        % LocalPError_temp(ring) = med_mod(pics_f1_temp(~isnan(pics_f1_temp))',-(pics_f2_temp(~isnan(pics_f2_temp)))');

                    else
                        GlobalPError_temp(ring) = nan;
                    end
                    % corr_p_temp(ring) = my_xcorr2(Pics_f1{ring},-flip([picsf2{j}{ring,:}],2),true, true);
                end

                % localError = sum((patch_f1{1,k}+flip(patchf2,2)).^2,2);
                % GlobalKError = round(sqrt(sum((Par_f1{i}(:,3)  - (-flip(Par_f2{j}(:,3),2))).^2)),6);

                GlobalKError = round(sqrt(sum((Par_f1{i}(:,3)  - (-Par_f2{1,j}(:,3))).^2)),6);
                % GlobalKError = mean(abs(Par_f1{i}(:,3) - (-Par_f2{1,j}(:,3))) ./ max(abs(Par_f1{i}(:,3)), abs((Par_f2{1,j}(:,3)))));
                
                % LocalKError = med_mod(patch_f1{1,i}',-Par_f2{2,j}');
                % GlobalKError = HausdorffDist(Par_f1{i}(:,3)',-flip(Par_f2{j}(:,3),2)');
                % [corr_K, lags_K] = xcorr(Par_f1_curve,-(flip(Par_f2{j}(:,3),2)));
                
                % GlobalLError = round(sqrt(sum((Par_f1{i}(:,4)  - flip(Par_f2{j}(:,4),2)).^2)),6);
                GlobalLError = round(sqrt(sum((Par_f1{i}(:,4)  - Par_f2{1,j}(:,4)).^2)),6);

                % GlobalLError =  HausdorffDist(Par_f1{i}(:,4), Par_f2{j}(:,4));
                % [corr_L, lags_L] = xcorr(Par_f1_length,mean(Par_f2{j}(:,4),'omitnan'),0);
                
                Normalf2{j}(isnan(Normalf2{j})) = round(mean(mean(Normalf2{j},2,'omitnan'),'omitnan'),6);
                % GlobalNError = round(mean(sqrt(sum((Normal_f1 - flip(Normalf2{j},2)).^2)),'omitnan'),6);

                % GlobalNError = round(mean(sqrt(sum((Normal_f1 - Normalf2{j}).^2)),'omitnan'),6);

                % GlobalNError = mahalanobisDistanceAngles(Normal_f1, Normalf2{j});   
                % Chat = nearestSPD(cov(Normalf2{j}));
                % GlobalNError = mean(diag(pdist2(Normal_f1, Normalf2{j},'mahalanobis',Chat)));
                
                
                % LocalNError = med_mod(Normal_f1', Normalf2{j}');
                % GlobalNError = HausdorffDist(Normal_f1, flip(Normalf2{j},2));
                % [corr_n_test] = my_xcorr2(Normal_f1,flip(Normalf2{j},2),false,true);

                % [corr_n, lags_n] = xcorr(Normal_f1_2, flip(Normalf2{j}(4,~isnan(Normalf2{j}(4,:)))));

                GlobalPError = round(mean(GlobalPError_temp,'omitnan'),6);
                % GlobalPError = mode(GlobalPError_temp);

                LocalPError = round(mean(LocalPError_temp),6);
                % LocalPError = round(median(LocalPError_temp,'omitnan'),6);
                if(~synth)
                    % GlobalNError = round(mean(sqrt(sum(abs(Normal_f1 - (-Normalf2{j})),2)),'omitnan'),6);
                    % LocalNError = HausdorffDist(Normal_f1, Normalf2{j},[],[],"median");
                    % normDeg = mod(Normal_f1 + Normalf2{j},360)';
                    % LocalNError = mean(mean(min(360-normDeg, normDeg)));
                    % LocalNError = mean(mean(abs(Normal_f1 + Normalf2{j}),2));
                    % LocalNError = mean(mean(1./(diff ./ (1 + 0.1 * diff.^2)),2));
                   
                    % LocalNError = mean(mean(1./(diff ./ (1 + 0.1 * diff.^2)),2));
                    % LocalKError = HausdorffDist(patch_f1{1,i},-Par_f2{2,j},[],[],"median");

                    % X1 = [cosd(Normal_f1(:)) sind(Normal_f1(:))];
                    % X2 = [cosd(-Normalf2{j}(:)) sind(-Normalf2{j}(:))];

                    D = abs(Normal_f1 + Normalf2{j});
                    D = sort(D,'ascend');
                    LocalNError = prctile(D,10);

                    
                    X1 = Normal_f1';
                    X2 = Normalf2{j}';

                    [coeff, score, latent] = pca(X1);
                    % garder 95% variance
                    cumvar = cumsum(latent)/sum(latent);
                    k = find(cumvar > 0.95,1);
                    X1 = score(:,1:k);
                    [coeff, score, latent] = pca(X2);
                    % garder 95% variance
                    cumvar = cumsum(latent)/sum(latent);
                    k = find(cumvar > 0.95,1);
                    X2 = score(:,1:k);
                    D = mahal(-X2,X1);
                    D = sort(D,'ascend');
                    GlobalNError = prctile(D,10);
                    % GlobalNError = median(D(1:length(D/2)));

                    % GlobalNError = mean(vecnorm(X1 - X2, 2, 2));


                    lambda = 1e-3;
                    % C = cov(patch_f1{1,i}');
                    % C = C + lambda * eye(size(C));
                    A = patch_f1{1,i}(:);
                    B = Par_f2{2,j}(:);
                    A = zscore(A);
                    B = zscore(B);
                    [coeff, score, latent] = pca(A);
                    % garder 95% variance
                    cumvar = cumsum(latent)/sum(latent);
                    k = find(cumvar > 0.95,1);
                    XA = score(:,1:k);
                    [coeff, score, latent] = pca(B);
                    % garder 95% variance
                    cumvar = cumsum(latent)/sum(latent);
                    k = find(cumvar > 0.95,1);
                    XB = score(:,1:k);
                    D = mahal(-XB, XA);
                    % D = pdist2(XA,-XB,'cosine');
                    D = sort(D,'ascend');
                    LocalKError = prctile(D,10);
                    % LocalKError = median(D(1:length(D/2)));

                else
                    % GlobalNError = mean(mahal(Normal_f1, Normalf2{j}));
                    % GlobalNError = round(mean(sqrt(sum((Normal_f1 - Normalf2{j}).^2)),'omitnan'),6);
                    % GlobalNError = round(mean(sqrt(sum(abs(Normal_f1 - Normalf2{j}),2)),'omitnan'),6);
                    % angular_diff = abs(Normal_f1' - Normalf2{j}');
                    % angular_diff = min(angular_diff, 180 - angular_diff);
                    % GlobalNError = mean(sum(angular_diff(1:end,:)));

                    % LocalKError = HausdorffDist(patch_f1{1,i},-Par_f2{2,j},[],[],"median");
                    % LocalNError = HausdorffDist(Normal_f1, Normalf2{j},[],[],"median");

                    % GlobalNError = round(mean(sqrt(sum(abs(Normal_f1 - (-Normalf2{j})),2)),'omitnan'),6);
                    % GlobalNError = round(mean(sqrt(sum(abs(Normal_f1 - (Normalf2{j})),2)),'omitnan'),6);

                    LocalNError = mean(mean(abs(Normal_f1 - Normalf2{j}),2));
                    LocalKError = mean(diag(pdist2(patch_f1{1,i},-Par_f2{2,j},'mahalanobis')));
                
                end

                % corr_p = mean(corr_p_temp);
                

                % sum_error_l = mean(localError,'omitnan');
                % sum_error_g = mean(GlobalError,'omitnan');
                % distance_score = pdist2(mean(Par_f1(:,4)),mean(Par_f2(:,4)));
                % dist_patch = [dist_patch; patch_f1{3,k},j, sum_error_g, sum_error_l, distance_score, corr_K(lags_K == 0), corr_L(lags_L == 0), corr_n(lags_n == 0), corr_n_test, corr_p];
                
                if(learning)
                    if(synth)
                        gt1 = GT(:,1);
                        gt2 = GT(:,2);

                        if((any(i == gt1)) && any(gt2(i == gt1) == j)) % Si on correspond à la GT               
                            disp_gt = 1;
                        else
                            disp_gt = 0;
                        end  

                    else
                        idx = (GT.Var1 == i);
                        if any(idx) && any(abs(GT.Var2(idx) - j) <= 0)
                            disp_gt = 1;
                            disp([i,j])
                        else
                            disp_gt = 0;
                        end
                    end

                    % dist_patch(idx,:) = [i,j,GlobalKError, corr_K(lags_K == 0), GlobalLError, corr_L(lags_L == 0), GlobalNError, corr_n(lags_n == 0), corr_n_test, GlobalPError, corr_p, disp_gt];
                    dist_patch(j,:) = [i,j,GlobalKError, LocalKError, GlobalLError, inf, GlobalNError, LocalNError, inf, GlobalPError, LocalPError, disp_gt, parent, child, resolution];
               
                else
                    % dist_patch(idx,:) = [i,j,GlobalKError, corr_K(lags_K == 0), GlobalLError, corr_L(lags_L == 0), GlobalNError, corr_n(lags_n == 0), corr_n_test, GlobalPError, corr_p, parent, child];
                    dist_patch(j,:) = [i,j,GlobalKError, LocalKError, GlobalLError, inf, GlobalNError, LocalNError, inf, GlobalPError, LocalPError, parent, child, resolution];
                end

            end
            
            % if(learning && any(dist_patch(:,12)))
            %     % Calcul de la somme des valeurs de chaque ligne
            %     rowSums = sum(dist_patch(dist_patch(:,12) == 1,[3,7,10]), 2);
            %     % Trouver l'indice de la ligne avec la somme maximale
            %     [~, idxMaxRow] = max(rowSums);
            %     % Afficher la ligne avec la somme maximale
            %     maxRow = dist_patch(dist_patch(:,12) == 1, :);
            %     maxRow = maxRow(idxMaxRow,:);
            %     dist_patch(~(dist_patch(:,2) == maxRow(2)),12) = 0;
            % end

            % if(learning && ~synth)
            %     [~,idx] = min(sum(dist_patch(dist_patch(:,12) == 1,[3,7,10]),2));
            %     idx = find(dist_patch(:,12) == 1,1,'first') + idx-1;
            %     dist_patch(:,12) = 0;
            %     dist_patch(idx,12) = 1;
            % end
                
            
            dist_cat = vertcat(dist_cat,dist_patch);
            % max(dist_patch(idx,)
        end
end  

% outbenchmark = outGT1016m;
% out_test = [];
% out_test_2 = [];
% image = ab1;
% p = [3,7];
% %image = sortrows(image,2)
% other = [image.VarName1,[150:150+length(image.VarName1)-1]'];
% for i = 1 : length(image.VarName1)
% out_test = [out_test;outbenchmark(outbenchmark.parent == p(1) & outbenchmark.child == p(2) & outbenchmark.p == image.VarName1(i) & outbenchmark.c == image.VarName2(i),:)];
% out_test_2 = [out_test_2;outbenchmark(outbenchmark.parent == p(1) & outbenchmark.child == p(2) & outbenchmark.p == other(i,1) & outbenchmark.c == other(i,2),:)];
% end
% test_mean_1 = mean([out_test.ErrorK,out_test.errorK,out_test.ErrorN,out_test.errorN,out_test.ErrorP,out_test.errorP])
% test_mean_2 = mean([out_test_2.ErrorK(1:length(out_test.p)),out_test_2.errorK(1:length(out_test.p)),out_test_2.ErrorN(1:length(out_test.p)),out_test_2.errorN(1:length(out_test.p)),out_test_2.ErrorP(1:length(out_test.p)),out_test_2.errorP(1:length(out_test.p))])
% test_median_1 = median([out_test.ErrorK,out_test.errorK,out_test.ErrorN,out_test.errorN,out_test.ErrorP,out_test.errorP])
% test_median_2 = median([out_test_2.ErrorK(1:length(out_test.p)),out_test_2.errorK(1:length(out_test.p)),out_test_2.ErrorN(1:length(out_test.p)),out_test_2.errorN(1:length(out_test.p)),out_test_2.ErrorP(1:length(out_test.p)),out_test_2.errorP(1:length(out_test.p))])
% test_mode_1 = mode([out_test.ErrorK,out_test.errorK,out_test.ErrorN,out_test.errorN,out_test.ErrorP,out_test.errorP])
% test_mode_2 = mode([out_test_2.ErrorK(1:length(out_test.p)),out_test_2.errorK(1:length(out_test.p)),out_test_2.ErrorN(1:length(out_test.p)),out_test_2.errorN(1:length(out_test.p)),out_test_2.ErrorP(1:length(out_test.p)),out_test_2.errorP(1:length(out_test.p))])