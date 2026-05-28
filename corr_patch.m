function[dist_patch] = corr_patch(patch_f1, k1, patch_f2, k2, idx_patch_f2, mean_gap_f1, mean_gap_f2, Normales, pt_parent, pt_child, Pics)

% Données réelles
    dist_patch = [];
    poly1 = polyshape(pt_parent.Location(:,1:2),'Simplify',false);
    poly2 = polyshape(pt_child.Location(:,1:2),'Simplify',false);
    
    % GT = readtable("C:\Users\k-secret\Desktop\plot code\GT\HK-623_a_c_24_GT.xlsx");
        for k = length(patch_f1)-10 : length(patch_f1)
            disp(k)
            Par_f1 = double.empty;
            Normalf1 = double.empty;

            for i = 1 : size(patch_f1{2,k},1)

                idx_patch_1 = vertcat(patch_f1{2,k}{i,:});
                Pratt = CircleFitByPratt(unique(idx_patch_1(:,1:2),'rows'));
                dist_Pratt = (median(unique(idx_patch_1(:,1:2),'rows'))-Pratt(1:2))/1.1+Pratt(1:2); % Projection du centre du cercle au plus proche de la médiane
                
                % if(isPointInsidePolygon(dist_Pratt,k1{i}) == 1)
                %     in = -1;
                % else
                %     in = 1;
                % end

                if(isinterior(poly1,Pratt(1),Pratt(2)) == 1)
                    in = -1;
                else
                    in = 1;
                end

                [Global_normf1,~] = normalvector(unique(idx_patch_1(:,1:2),'rows'));
                [~, Norm_deg_f1] = angle_norm(Global_normf1,patch_f1{4,k}((i*2)-1:i*2,:));

                Pratt = [Pratt(1),Pratt(2),1./(Pratt(3).*in)];
                dist_points = sum(mean_gap(unique(idx_patch_1(:,1:2),'rows')));
                gap_points_f1 = mean_gap(unique(idx_patch_1(:,1:2),'rows'));
                Par_f1 = [Par_f1;Pratt,dist_points/mean_gap_f1, gap_points_f1];
                Normalf1 = [Normalf1;Norm_deg_f1];
            end

            for j = 1 : length(patch_f2)-size(patch_f1{1,k},2)

                Par_f2 = double.empty;
                Normalf2 = double.empty;
                patchf2 = patch_f2(:,j:size(patch_f1{1,k},2)+j-1); %!!!!!!!!!!!!!!!!!
                normf2 = Normales(:,j:size(patch_f1{4,k},2)+j-1);
                picsf2 = Pics(:,j:size(patch_f1{5,k},2)+j-1);
                idx_patch_2 = idx_patch_f2(:,j:size(patch_f1{1,k},2)+j-1);
                idx_temp = double.empty;
                corr_p_temp = double.empty;

                for l = 1 : size(idx_patch_2,1)
                    
                    idx_temp = vertcat(idx_patch_2{l,:});
                    Pratt = CircleFitByPratt(unique(idx_temp(:,1:2),'rows'));
                    
                    % dist_Pratt = (median(unique(idx_temp(:,1:2),'rows'))-Pratt(1:2))/1.1+Pratt(1:2); % Projection du centre du cercle au plus proche de la médiane
                    % 
                    % if(isPointInsidePolygon(dist_Pratt,k2{l}) == 1)
                    %     in = 1;
                    % else
                    %     in = -1;
                    % end

                    if(isinterior(poly2,Pratt(1),Pratt(2)) == 1)
                        in = -1;
                    else
                        in = 1;
                    end
                    
                    [Global_normf2,~] = normalvector(unique(idx_temp(:,1:2),'rows'));

                    % Global_normf2 = invert_normals(Global_normf2',{unique(idx_temp(:,1:2),'rows')});
                    [Norm_rad_f2, Norm_deg_f2] = angle_norm(Global_normf2,normf2((l*2)-1:l*2,:));

                    Pratt = [Pratt(1),Pratt(2),1./(Pratt(3).*in)];
                    dist_points = sum(mean_gap(unique(idx_temp(:,1:2),'rows')));
                    gap_points_f2 = mean_gap(unique(idx_temp(:,1:2),'rows'));
                    Par_f2 = [Par_f2;Pratt, dist_points/mean_gap_f2, gap_points_f2];
                    Normalf2 = [Normalf2;Norm_deg_f2];
                    corr_p_temp = [corr_p_temp ; my_xcorr2(cell2mat(patch_f1{5,k}(i,:)),flip(cell2mat(picsf2(i,:)),2),true, true)];
                end

                localError = sum((patch_f1{1,k}+flip(patchf2,2)).^2,2);
                GlobalError = (Par_f1(:,3)+flip(Par_f2(:,3),2)).^2;
                [corr_K, lags_K] = xcorr(Par_f1(:,3),flip(Par_f2(:,3),2),'normalized');
                [corr_L, lags_L] = xcorr(mean(Par_f1(:,4),'omitnan'),mean(Par_f2(:,4),'omitnan'),0,'normalized');
                [corr_n_test] = my_xcorr2(reshape(Normalf1(~isnan(Normalf1)),7,size(Normalf1,2)),flip(reshape(Normalf2(~isnan(Normalf2)),7,size(Normalf2,2)),2),true,true);
                [corr_n, lags_n] = xcorr(Normalf1(4,~isnan(Normalf1(4,:))), flip(Normalf2(4,~isnan(Normalf2(4,:)))),'normalized');
                corr_p = mean(corr_p_temp);
                
                % lags_n = xcorr2_lag0(reshape(Normalf1(~isnan(Normalf1)),7,size(Normalf1,2)),corr_n);

                sum_error_l = mean(localError,'omitnan');
                sum_error_g = mean(GlobalError,'omitnan');
                distance_score = pdist2(mean(Par_f1(:,4)),mean(Par_f2(:,4)));
                dist_patch = [dist_patch; patch_f1{3,k},j, sum_error_g, sum_error_l, distance_score, corr_K(lags_K == 0), corr_L(lags_L == 0), corr_n(lags_n == 0), corr_n_test, corr_p];

                % if((any(k == GT.Var1)) & any((GT.Var2(k == GT.Var1)) == [j-5 : j+5])) % Si on correspond à la GT               
                % 
                % end   

            end  
        end