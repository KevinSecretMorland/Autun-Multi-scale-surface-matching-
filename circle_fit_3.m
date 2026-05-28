clear
close all
clc
tic
% 
% N_model = ['42-a'; '42-b'];
% directory = '22-May-2015';
% N_model = ['420_b' ; '420_c'];
% directory = '30-Sep-2015';
% N_model = ['430_c' ; '430_d' ; '430_c' ; '430_d' ; '430_e'];
% directory = '30-Sep-2015';
N_model = {'545_ab' ; '545_c' ; '545_gh'; '545_d'; '545_e'; '545_f' ; '545_i' ; '545_jk'};
directory = '14-Oct-2015';
% N_model = {'488_a'; '488_b'};
% directory = '01-Oct-2015';
% N_model = {'120-a'; '120-c'; '120-c'};
% directory = '17-Jun-2015';
% N_model = {'233_a'; '233_c'};
% directory = {'09-Sep-2015'};
% N_model = {'609'};
% directory = {'15-Oct-2015'; '15-Oct-2015_V'};
% N_model = {'857'};
% directory = ['10-Nov-2015'];
% N_model = {'539' ; '539b_a' ; '539b_b'; '539b_c'};
% directory = '08-Oct-2015';
% 
% N_model = {'623_a' ; '623_b' ; '623_c'; '623_d'};
% directory = '15-Oct-2015';


[Pt_Ring, Ring, n_Ring] = load_pcd(directory,N_model);

P1 = 3;
P2 = 4;

load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{P1} '_' directory '_ver1_2D.mat'])
figure(1)
imshow(fliplr(image2d))
load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{P2} '_' directory '_ver1_2D.mat'])
figure(2)
imshow(fliplr(image2d))


% for i = 1 : size(N_model,1)
%     mkdir (['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i}]);
%     Resolution = 3;
%     Data = cell.empty;
%     temp = cell.empty;
%     watch = 1;
% 
% %     while(true)
%     for j = 1 : n_Ring(i)
%         Fig{i}{j} = [Pt_Ring{i}(j).Location(:,1), Pt_Ring{i}(j).Location(:,2), Pt_Ring{i}(j).Location(:,3)];        
%         %Curvature caracterisation with or without centroid (true of false)
% %             [K_curve, Radius_1, Orientation_mat_t, detO, c, alpha, prim_direction, rho, theta, rho_theta_d, rho_theta, d1, d2, dim, Radius_2, Rough] = curvatures(Fig{i}{j}, Resolution-1);
%         [detO, c, alpha, prim_direction, Circle_Pratt_Radius] = curvatures(Fig{i}{j}, Resolution-1);
%         Data{j} = table(c, alpha, prim_direction, Circle_Pratt_Radius, detO);
%     end
%     save(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_' num2str(Resolution) '.mat'], 'Data');
% %         if ((mean(Data{j}.Rough) >= 0.9) || (mean(Data{j}.Rough) == watch) || (isnan(mean(Data{j}.Rough)) == 1))
% %             disp(mean(Data{j}.Rough))
% %             disp(Resolution)
% %             Data = cell.empty;
% %             break;
% %         end
% %         watch = (mean(Data{j}.Rough));
% %         disp(mean(Data{j}.Rough))
% %         Resolution = Resolution + 2;
% %     end
% end
Figure = struct.empty;
disp("Loading for Figures...")
for reference_point = 1 : size(N_model)
    Figure = [Figure; load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{reference_point} '/HK-' N_model{reference_point} '_res_3.mat'])];
end
disp("Figures loaded successfully!")


% Figure_1 = Figure(3).Data{n_ring_1}(437:570,:);
% Figure_2 = Figure(4).Data{n_ring_2}(48:159,:);

num_rings = 50;
% min_rings = 100;
resolution = 10;
% rings = [min_rings-num_rings-1 : min_rings-1, min_rings : min_rings+num_rings-1];
% rings = [min_rings : min_rings+num_rings-1];
% match_non_fused = cell.empty;
% match_non_fused_scores = cell.empty;

% for i  = 1 : num_rings
    
%     actual_ring = rings(i);
actual_ring = 150;
fprintf("Actual_Ring : %d\n", actual_ring)
fprintf("Number of rings : %d\n", num_rings)
fprintf("Resolution : %d\n", resolution)

% f_m = double.empty;
% for k  = 1 : num_rings
%     
%     actual_ring = rings(k);
% for z = 1 : orbital_rings
Figure_1 = Figure(P1).Data{actual_ring};
Figure_2 = Figure(P2).Data{actual_ring};

%     [curvefig_1,idx_curve_1] = sort((180-Figure_1.alpha*180/pi).*Figure_1.c, 'descend');
%     [curvefig_2,idx_curve_2] = sort((180-Figure_2.alpha*180/pi).*Figure_2.c, 'descend');
%     
%     curvefig_1 = [curvefig_1,idx_curve_1,(1:length(Figure_1.alpha))'];
%     curvefig_2 = [curvefig_2,idx_curve_2,(1:length(Figure_2.alpha))'];

% curvefig_1 = [curvefig_1(curvefig_1(:,1) >= 30 & curvefig_1(:,1) <= 150,:);curvefig_1(curvefig_1(:,1) <= -30 & curvefig_1(:,1) >= -150,:)];
% curvefig_1_concave = curvefig_1((curvefig_1(:,1) < 0),:);
%     
%     curvefig_1 = sortrows(curvefig_1((curvefig_1(:,1) < 0),:),'descend');
%     curvefig_2 = sortrows(curvefig_2((curvefig_2(:,1) < 0),:),'descend');

% circle_fit_pts_fig_1 = first_fit_circle(Pt_Ring{3}(n_ring_1).Location(437:570,:), Pt_Ring{3}(n_ring_1).Location(:,1:2), curvefig_1, Alpha);
% circle_fit_pts_fig_2 = first_fit_circle(Pt_Ring{4}(n_ring_2).Location(48:159,:), Pt_Ring{4}(n_ring_2).Location(:,1:2), curvefig_2, Alpha);
%circle_fit_pts_fig_1{i} = first_fit_circle(Pt_Ring{3}(actual_ring).Location, Pt_Ring{3}(actual_ring).Location, Figure_1, curvefig_1, Alpha);
%circle_fit_pts_fig_2{i} = first_fit_circle(Pt_Ring{4}(actual_ring).Location, Pt_Ring{4}(actual_ring).Location, Figure_2, curvefig_2, Alpha);

disp("First Matching..")
circle_fit_pts_fig_1 = first_fit_circle(Pt_Ring{P1}(actual_ring).Location, Pt_Ring{P1}(actual_ring).Location, Figure_1);
circle_fit_pts_fig_2 = first_fit_circle(Pt_Ring{P2}(actual_ring).Location, Pt_Ring{P2}(actual_ring).Location, Figure_2);
[score,get_score] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, actual_ring,"", false, false, false, "", resolution); %First matching
original_score = get_score;

disp("Matching on z..")
rings = actual_ring+1:actual_ring+num_rings;
toto = double.empty;
for z = 1 : num_rings
    actual_ring = rings(z);
    Figure_1 = Figure(P1).Data{actual_ring};
    Figure_2 = Figure(P2).Data{actual_ring};
    circle_fit_pred_fig_1 = first_fit_circle(Pt_Ring{P1}(actual_ring).Location, Pt_Ring{P1}(actual_ring).Location, Figure_1);
    circle_fit_pred_fig_2 = first_fit_circle(Pt_Ring{P2}(actual_ring).Location, Pt_Ring{P2}(actual_ring).Location, Figure_2);

    [~,get_pred] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, actual_ring, z, true, false, true, original_score,resolution);%Prediction

    [score,get_matched,lalatest] = dist_patch(circle_fit_pred_fig_1, circle_fit_pred_fig_2, Pt_Ring, P1, P2, actual_ring, z, false, true, "", get_pred, resolution);%True Matching
    toto = [toto,lalatest];
end

disp("Matching on -z..")
rings = actual_ring-num_rings:actual_ring-1;
for z = 1 : num_rings
    actual_ring = rings(z);
    Figure_1 = Figure(P1).Data{actual_ring};
    Figure_2 = Figure(P2).Data{actual_ring};
    circle_fit_pred_fig_1 = first_fit_circle(Pt_Ring{P1}(actual_ring).Location, Pt_Ring{P1}(actual_ring).Location, Figure_1);
    circle_fit_pred_fig_2 = first_fit_circle(Pt_Ring{P2}(actual_ring).Location, Pt_Ring{P2}(actual_ring).Location, Figure_2);

    [~,get_pred] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, actual_ring, -z, true, false, true, original_score, resolution);%Prediction

    [score,get_matched,lalatest] = dist_patch(circle_fit_pred_fig_1, circle_fit_pred_fig_2, Pt_Ring, P1, P2, actual_ring, -z, false, true, "", get_pred,resolution);%True Matching
    toto = [toto,lalatest];
end

totosum = sum(toto,2);
% [a,b] = min(totosum);
[out,idx] = sort(totosum);
a = out(1);
b = idx(1);
pts_match_f1 = vertcat(circle_fit_pts_fig_1{get_score(b,2):get_score(b,2)+resolution,1});
pts_match_f2 = vertcat(circle_fit_pts_fig_2{get_score(b,3):get_score(b,3)+resolution,1});
figure
scatter(Pt_Ring{P1}(100).Location(:,1), Pt_Ring{P1}(100).Location(:,2))
hold on
scatter(Pt_Ring{P2}(100).Location(:,1)+50, Pt_Ring{P2}(100).Location(:,2)-150)
scatter(pts_match_f1(:,1),pts_match_f1(:,2))
scatter(pts_match_f2(:,1)+50,pts_match_f2(:,2)-150)

timeElapsed = toc
% end
%     num_res = 20;
%     for i = 1 : num_res
%         resolution = 3*i;
%         match{i} = get_match(circle_fit_pts_fig_1, circle_fit_pts_fig_2, resolution);
% %     [match_non_fused{i},match_non_fused_scores{i}] = get_match(circle_fit_pts_fig_1{i}, circle_fit_pts_fig_2{i});
%     end
%     final_match = double.empty;
%     for i = 2  : length(match)
%         for j = 1 : length(match{1})
%             if(ismember(match{1}(j,2:3),match{i}(:,2:3)) == [1 1])
%                 if(ismember(match{1}(j,2:3),final_match) == [0 0])
%                     final_match = [final_match;match{1}(j,2:3), match{1}(j,4)];
%                 end
%             end
%         end
%     end
% 
%     for i = 1 : length(final_match)
%         dist1 = circle_fit_pts_fig_1{final_match(i,1),1}(round(length(circle_fit_pts_fig_1{final_match(i,1),1})/2),:);
%         dist2 = circle_fit_pts_fig_2{final_match(i,2),1}(round(length(circle_fit_pts_fig_2{final_match(i,2),1})/2),:);
%         chk_dist(i) = pdist2(dist1,dist2);
%     end
%     chk_linear = double.empty;
% %     for i = 1 : length(chk_dist)
% %         linear_dist = pdist2(chk_dist(i),chk_dist(:));
% %         if (linear_dist<0.1)
% %             chk_linear = [chk_linear;linear_dist(linear_dist<0.1)];
% %         else
% %             chk_linear = [chk_linear;linear_dist(linear_dist>0.1)];
% %         end
% %     end

%     figure
%     scatter(Pt_Ring{P1}(100).Location(:,1), Pt_Ring{P1}(100).Location(:,2))
%     hold on
%     scatter(Pt_Ring{P2}(100).Location(:,1)+50, Pt_Ring{P2}(100).Location(:,2)-150)

% end
% function[match] = get_match(circle_fit_pts_fig_1, circle_fit_pts_fig_2, resolution)
%     match = double.empty;
%     for i = 1 : length(circle_fit_pts_fig_1)      
%         score_dist = double.empty;
%         for j = 1 : length(circle_fit_pts_fig_2)
%             if(circle_fit_pts_fig_1{i,5} ~= circle_fit_pts_fig_2{j,5})
%                 score_dist(j) = abs(circle_fit_pts_fig_1{i,8} - circle_fit_pts_fig_2{j,8});          
%             else
%                 score_dist(j) = inf;
%             end        
%         end
%         [min_match(i), idx_match(i)] = min(score_dist(:));
%         if(mod(i,resolution) == 0)       
%             [min_mat,idx_mat] = min(min_match(:,min_match>0));
%             match = [match;i,i-resolution+idx_mat, idx_match(i-resolution+idx_mat),min_mat];
%             min_match = double.empty;
%     %         [match(i,1), match(i,2)] = find(test==min_mat);
%     %         test = double.empty;
%         end       
%     end
% end


% % % % test = double.empty;
% % % % get_score = sortrows(get_score,2);
% % % % j = 1;
% % % % for i = j : length(get_score)
% % % %     temp = double.empty;
% % % % 
% % % %     for j = i : length(get_score)
% % % %         if(i~=j)            
% % % %             Omega = get_score(i,5)./get_score(j,5);  
% % % %             if(Omega >= 0.90 && Omega <= 1.1)
% % % %                 temp = [temp;i;j];                
% % % %             else
% % % %                 test{i,1} = get_score(unique(temp),:);
% % % %                 test{i,2} = length(temp);
% % % % %                 test{i,3} = mean(get_score(unique(temp),1));
% % % %                 break;            
% % % %             end
% % % %         end
% % % %     end
% % % % 
% % % % end

% for i = j : length(get_score)
%     temp = double.empty;
% 
%     for j = i : length(get_score)
%         if(i~=j)            
% %             Omega = get_score(i,4)./get_score(j,4);  
% %             Omega = pdist2(get_score(i,4),get_score(j,4));
%             Omega = abs(get_score(i,4)-get_score(j,4));
%             if(Omega <= get_score(i)/10)
%                 temp = [temp;i;j];
%                 
%             else
%                 test{i,1} = get_score(unique(temp),:);
%                 test{i,2} = length(temp);
%                 break;            
%             end
%         end
%     end
% 
% end


% % % % test(cellfun(@isempty,test)) = {0};
% % % % test(cellfun(@(x) ~x(1),test(:,1)),:) = [];
% % % % 
% % % % 
% % % % 
% % % % [~,idx_max] = max([test{:,2}]);
% % % % best_match = test{idx_max};
% % % % 
% % % % idx_match_f1 = double.empty;
% % % % idx_match_f2 = double.empty;
% % % % for i = 1 : size(best_match,1)
% % % %     idx_match_f1 = [idx_match_f1,best_match(i,2):best_match(i,2)+resolution-1];
% % % %     idx_match_f2 = [idx_match_f2,best_match(i,3):best_match(i,3)+resolution-1];
% % % % end
% % % % 
% % % % pts_match_f1 = vertcat(circle_fit_pts_fig_1{idx_match_f1(:,:),1});
% % % % pts_match_f2 = vertcat(circle_fit_pts_fig_2{idx_match_f2(:,:),1});
% % % % 
% % % % figure
% % % % scatter(Pt_Ring{P1}(100).Location(:,1), Pt_Ring{P1}(100).Location(:,2))
% % % % hold on
% % % % scatter(Pt_Ring{P2}(100).Location(:,1)+50, Pt_Ring{P2}(100).Location(:,2)-150)
% % % % scatter(pts_match_f1(:,1),pts_match_f1(:,2))
% % % % scatter(pts_match_f2(:,1)+50,pts_match_f2(:,2)-150)
% % % % 
% % % % x = randn(1, 500);
% % % % y = randn(1, 500);
% % % % X = vertcat(x, y).';
% % % % cov_matrix(X)

function[score, get_score,lala2] = dist_patch(circle_fit_fig_1,circle_fit_fig_2, Pt_Ring, P1, P2, actual_ring, z, pred, lala, get_original_score, get_pred,resolution)
    score = double.empty;
    
    if(lala == false)
        if(get_original_score == false)
            for i = 1 : resolution : length(circle_fit_fig_1)
                f1_f2_dist = double.empty;
                if(i+resolution <= length(circle_fit_fig_1))
                    Patch_f1 = [circle_fit_fig_1{i:i+resolution-1,8}];
                else
                    break;
                end
                for j = 1 : resolution : length(circle_fit_fig_2)
                    if(j+resolution <= length(circle_fit_fig_2))
                        Patch_f2 = [circle_fit_fig_2{j:j+resolution-1,8}];
                        f1_f2_dist = [f1_f2_dist;sum(abs(Patch_f1+Patch_f2)),i,j,(dot(Patch_f1',Patch_f2))./(norm(Patch_f1)*norm(Patch_f2))];
            %             f1_f2_dist = [f1_f2_dist;(dot(Patch_f1,Patch_f2))/(norm(Patch_f1)*norm(Patch_f2)),i,j];
            
                    end
                end
                    [min_dist,idx_dist] = min(f1_f2_dist(:,1)) ;
                    score = [score;min_dist, f1_f2_dist(idx_dist,2), f1_f2_dist(idx_dist,3)];
            end
        elseif(get_original_score == true)
            score = get_pred;
        end

    elseif(lala == true)

        for i = 1 : length(get_pred)
            f1_f2_dist = double.empty;

            if(get_pred(i,2)+resolution <= length(circle_fit_fig_1))
                Patch_f1 = [circle_fit_fig_1{get_pred(i,2):get_pred(i,2)+resolution-1,8}];
            elseif(get_pred(i,2)+resolution >= length(circle_fit_fig_1)) && get_pred(i,2) <= length(circle_fit_fig_1)
                Patch_f1 = [circle_fit_fig_1{[get_pred(i,2):get_pred(i,2)+length(circle_fit_fig_1)-get_pred(i,2),1:1+resolution-length(get_pred(i,2):get_pred(i,2)+length(circle_fit_fig_1)-get_pred(i,2))-1],8}];
            else
                Patch_f1 = zeros(1,resolution);

            end
            for j = 1 : resolution : length(circle_fit_fig_2)
                if(j+resolution <= length(circle_fit_fig_2))
                    Patch_f2 = [circle_fit_fig_2{j:j+resolution-1,8}];
%                     size(Patch_f2)
                    f1_f2_dist = [f1_f2_dist;sum(abs(Patch_f1+Patch_f2)),i,j];
        %             f1_f2_dist = [f1_f2_dist;(dot(Patch_f1,Patch_f2))/(norm(Patch_f1)*norm(Patch_f2)),i,j];
        
                end
            end
                [min_dist,idx_dist] = min(f1_f2_dist(:,1));    

                score = [score;min_dist, get_pred(f1_f2_dist(idx_dist,2),2), f1_f2_dist(idx_dist,3)];
        end
        lala2 = abs(score(:,3)-get_pred(:,3));

    end

    get_score = double.empty;
    for i = 1 : length(score)
%         if(length(score(ismember(score(:,3),i))) > 1)  %Récupère les meilleurs résultats de chaque groupes
%             test = min(score(ismember(score(:,3),i)));
%             f_score = score(score(:,1) == test, :);    
%         else
%             f_score =  score(ismember(score(:,3),i), :);
%         end
%         if(isempty(f_score) == 0)
%             f1 = vertcat(circle_fit_fig_1{f_score(1,2):f_score(1,2)+resolution-1,1});
%             f2 = vertcat(circle_fit_fig_2{f_score(1,3):f_score(1,3)+resolution-1,1});
%             dist1 = f1(round(length(f1)/2),:);%point milieu pour calcule de distance
%             dist2 = f2(round(length(f2)/2),:);
%         end    
            if(pred == true)

                distances_P1 = sqrt(sum(bsxfun(@minus, Pt_Ring{1,P1}(1,actual_ring+z).Location, circle_fit_fig_1{score(i,2),1}(1,:)).^2,2));
                distances_P2 = sqrt(sum(bsxfun(@minus, Pt_Ring{1,P2}(1,actual_ring+z).Location, circle_fit_fig_2{score(i,3),1}(1,:)).^2,2));

                if(length(find(distances_P1==min(distances_P1)))>1)
                    distances_P1 = distances_P1(1);
                elseif(length(find(distances_P2==min(distances_P2)))>1)
                    distances_P2 = distances_P2(1);
                end

                Prediction = [find(distances_P1==min(distances_P1)),find(distances_P2==min(distances_P2))];
                get_score = [get_score;score(i,1),Prediction(:,1), Prediction(:,2)];

            elseif(pred == false)
    %         dist1 = mean(f1);
    %         dist2 = mean(f2);
    %         get_dist = sqrt((dist1-dist2).^2);
%             get_score = [get_score;f_score,pdist2(dist1,dist2)];
                get_score = score;
            end
    %         get_score = [get_score;f_score,pdist2(get_dist(:,1), get_dist(:,2))];
            
        
    end
    
end

function[circle_fit_pts] = first_fit_circle(Pt_Ring_cropped,Pt_Ring, Figure)

    circle_fit_pts = cell.empty;
%     for reference_point = 1 : length(curvefig)
    for reference_point = 1 : length(Pt_Ring)
        max_points = 3;
        pt_coord = double.empty;
        Pratt = double.empty;
        Q = inf;
        rmse = 0;
        Alpha = 1;
        centroid = [0,0];

        while(true)       
%             if (Q <= Alpha || (curvefig(reference_point,2) + (max_points)) > length(Pt_Ring_cropped))
%                 break;
%             end
            if (Q < Alpha || rmse > 0.1 || (reference_point + (max_points)) > length(Pt_Ring_cropped))
                break;
            end
%             pt = curvefig(reference_point,2)+(0:max_points);
            pt = reference_point+(0:max_points);
            pt_coord = Pt_Ring_cropped(pt,1:2);
            
            Pratt = CircleFitByPratt(pt_coord); %Radius dans centers of fit circle
%             r_pts = sqrt(((Pt_Ring_cropped(curvefig(reference_point,2)+(0:max_points),1))-Pratt(1)).^2+((Pt_Ring_cropped(curvefig(reference_point,2)+(0:max_points),2))-Pratt(2)).^2); %Radius of points
            r_pts = sqrt(((Pt_Ring_cropped(reference_point+(0:max_points),1))-Pratt(1)).^2+((Pt_Ring_cropped(reference_point+(0:max_points),2))-Pratt(2)).^2); %Radius of points
            rmse = sqrt(var(r_pts-Pratt(3))); %Fitting error

            if (round(mean(r_pts) - Pratt(3),6) == 0)
                LambdaX = zeros(length(pt_coord),1);
            else
                LambdaX = (r_pts-Pratt(3))./abs(r_pts-Pratt(3)); %Instability of points around the circle
            end
    
            Q = std(LambdaX); %Quality of instability with standard deviation;

            max_points = max_points + 1;
        end
        
        if(~isempty(pt_coord))
            normals = normalvector(pt_coord);
            ang_normals = acos(normals(1))*180/pi;
            d1 = pdist2(([Pratt(1),Pratt(2)]), centroid);
            d2 = pdist2(median(pt_coord),centroid);
            Phi = 1 + (d2./d1); %]1 ; C(x,y)[
            Gamma = ([Pratt(1), Pratt(2)]) - median(pt_coord);
            Omega = ([Pratt(1), Pratt(2)]) - (Gamma./Phi);
            in = inpolygon(Omega(:,1), Omega(:,2), Pt_Ring(:,1), Pt_Ring(:,2));
            if(in == 0)
                in = -1;
            end
            circle_fit_pts{reference_point,1} = Pt_Ring_cropped(pt,:); %Points fitted
            circle_fit_pts{reference_point,2} = Pratt; %Circle fitting
            circle_fit_pts{reference_point,3} = Q; %Quality of instability with standard deviation;
            circle_fit_pts{reference_point,4} = rmse; %Fitting error
            circle_fit_pts{reference_point,5} = in; %Convex or concave
            circle_fit_pts{reference_point,6} = Figure(pt(1:end-2),1:2);
            circle_fit_pts{reference_point,7} = [normals;ang_normals];
            circle_fit_pts{reference_point,8} = (ang_normals+(1./Pratt(3)))*in;
        end       
    end
    
end

function[Cov] = covariance(x,y)
    xbar = mean(x);
    ybar = mean(y);
    Cov = sum((x-xbar).*(y-ybar))./(length(x)-1);
end

function[cov_mat] = cov_matrix(X)
    cov_mat = [[covariance(X(:,1), X(:,1)), covariance(X(:,1), X(:,2))],
              [covariance(X(:,2), X(:,1)), covariance(X(:,2), X(:,2))]];

end
  
function[out] = normalvector(pts)

    data = [pts(:,1), pts(:,2)];
    A = cov(data);
    [V, LAMBDA] = eig(A);
    [~,idx] = min(diag(LAMBDA));
    out = V(:,idx)./norm(V(:,idx));

end