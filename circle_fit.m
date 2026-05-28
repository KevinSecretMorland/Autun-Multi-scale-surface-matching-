clear
close all
clc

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

[Pt_Ring, Ring, n_Ring] = load_pcd(directory,N_model);

load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{4} '_' directory '_ver1_2D.mat'])
figure(1)
imshow(fliplr(image2d))
load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{3} '_' directory '_ver1_2D.mat'])
figure(2)
imshow(fliplr(image2d))
% mkdir ('C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics');
% % 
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

for reference_point = 1 : size(N_model)

    Figure(reference_point) = load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{reference_point} '/HK-' N_model{reference_point} '_res_3.mat']);

end


% n_ring_1 = 105;
% n_ring_2 = 105;

Alpha = 1;

% Figure_1 = Figure(3).Data{n_ring_1}(437:570,:);
% Figure_2 = Figure(4).Data{n_ring_2}(48:159,:);

num_rings = 40;
min_rings = 100;
rings = min_rings : min_rings+num_rings-1;
match_non_fused = cell.empty;
match_non_fused_scores = cell.empty;

for i  = 1 : num_rings
    
    actual_ring = rings(i);
    disp(actual_ring)

    Figure_1 = Figure(3).Data{actual_ring};
    Figure_2 = Figure(4).Data{actual_ring};
    
    [curvefig_1,idx_curve_1] = sort((180-Figure_1.alpha*180/pi).*Figure_1.c, 'descend');
    [curvefig_2,idx_curve_2] = sort((180-Figure_2.alpha*180/pi).*Figure_2.c, 'descend');
    
    curvefig_1 = [curvefig_1,idx_curve_1,(1:length(Figure_1.alpha))'];
    curvefig_2 = [curvefig_2,idx_curve_2,(1:length(Figure_2.alpha))'];
    
    % curvefig_1 = [curvefig_1(curvefig_1(:,1) >= 30 & curvefig_1(:,1) <= 150,:);curvefig_1(curvefig_1(:,1) <= -30 & curvefig_1(:,1) >= -150,:)];
    % curvefig_1_concave = curvefig_1((curvefig_1(:,1) < 0),:);
    
    curvefig_1 = sortrows(curvefig_1((curvefig_1(:,1) < 0),:),'descend');
    curvefig_2 = sortrows(curvefig_2((curvefig_2(:,1) < 0),:),'descend');

    % circle_fit_pts_fig_1 = first_fit_circle(Pt_Ring{3}(n_ring_1).Location(437:570,:), Pt_Ring{3}(n_ring_1).Location(:,1:2), curvefig_1, Alpha);
    % circle_fit_pts_fig_2 = first_fit_circle(Pt_Ring{4}(n_ring_2).Location(48:159,:), Pt_Ring{4}(n_ring_2).Location(:,1:2), curvefig_2, Alpha);
    circle_fit_pts_fig_1{i} = first_fit_circle(Pt_Ring{3}(actual_ring).Location, Pt_Ring{3}(actual_ring).Location, Figure_1, curvefig_1, Alpha);
    circle_fit_pts_fig_2{i} = first_fit_circle(Pt_Ring{4}(actual_ring).Location, Pt_Ring{4}(actual_ring).Location, Figure_2, curvefig_2, Alpha);
    
    [match_non_fused{i},match_non_fused_scores{i}] = get_match(circle_fit_pts_fig_1{i}, circle_fit_pts_fig_2{i});
    
end

occurance = get_occurance(match_non_fused);

% test_occu = cell.empty;
% GC = cell.empty;
% GR = cell.empty;
% occurance = cell.empty;
% for i = 1 : length(match_non_fused_scores)        %PROBLEME ??
%     for j = 1 : length(match_non_fused_scores)
%         for k = 1 : length(match_non_fused_scores{j})
%             if(any(match_non_fused_scores{j}(2,k)) && i~=j)
%                 test_occu{j,k} = match_non_fused_scores{i}(2,find(match_non_fused_scores{i}(2,:) == match_non_fused_scores{j}(2,k)));
%             end
%         end
%     end
% end
% 
% for i = 1 : length(test_occu)
%     if(~isempty([test_occu{:,i}]))
%         [GC{i},GR{i}] = groupcounts([test_occu{:,i}]');
%         if(mean(GC{i})>1)
%             occurance{1,i} = i;
%             occurance{2,i} = GR{i}(GC{i} == max(GC{i}));
%         end
%     end
% end
% % occurance = cell2mat(occurance);

temp = double.empty;
for i = 1 : length(circle_fit_pts_fig_1)
    temp(i) = length(circle_fit_pts_fig_1{i});
end
[~,fig_1_test] = max(temp);
for i = 1 : length(circle_fit_pts_fig_2)
    temp(i) = length(circle_fit_pts_fig_2{i});
end
[~,fig_2_test] = max(temp);

figure(8)
new_occurance = {occurance{1,:};occurance{2,:}};
for i = 1 : length(occurance)
    hold on
    if(~isempty(occurance{1,i}))
        if(length(occurance{2,i})>1)
            for j = 1 : length(occurance{2,i})
                scatter(circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(:,1),circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(:,2))
                scatter(circle_fit_pts_fig_2{fig_2_test}{occurance{2,i}(j),1}(:,1)+50,circle_fit_pts_fig_2{fig_2_test}{occurance{2,i}(j),1}(:,2)-150)
                line([circle_fit_pts_fig_2{fig_2_test}{occurance{2,i}(j),1}(1,1)+50, circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(1,1)], [circle_fit_pts_fig_2{fig_2_test}{occurance{2,i}(j),1}(1,2)-150, circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(1,2)])
            end
        else
            scatter(circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(:,1),circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(:,2))
            scatter(circle_fit_pts_fig_2{fig_2_test}{occurance{2,i},1}(:,1)+50,circle_fit_pts_fig_2{fig_2_test}{occurance{2,i},1}(:,2)-150)
            line([circle_fit_pts_fig_2{fig_2_test}{occurance{2,i},1}(1,1)+50, circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(1,1)], [circle_fit_pts_fig_2{fig_2_test}{occurance{2,i},1}(1,2)-150, circle_fit_pts_fig_1{fig_1_test}{occurance{1,i},1}(1,2)])
        end
    end
end


% Fused_points_f1 = Resolution(Pt_Ring{3}(n_ring_1).Location(437:570,:), Pt_Ring{3}(n_ring_1).Location(:,1:2), circle_fit_pts_fig_1, curvefig_1);
% Fused_points_f2 = Resolution(Pt_Ring{4}(n_ring_2).Location(48:159,:), Pt_Ring{4}(n_ring_2).Location(:,1:2), circle_fit_pts_fig_2, curvefig_2);
% disp("duh 1")
% Fused_points_f1 = Resolution(Pt_Ring{3}(n_ring_1).Location, Pt_Ring{3}(n_ring_1).Location, Figure_1, circle_fit_pts_fig_1, curvefig_1);
% disp("duh 2")
% Fused_points_f2 = Resolution(Pt_Ring{4}(n_ring_2).Location, Pt_Ring{4}(n_ring_2).Location, Figure_2, circle_fit_pts_fig_2, curvefig_2);
% 
% [match_fused, match_fused_scores] = get_match(Fused_points_f1, Fused_points_f2);

% fn = figure(5)
% reference_point = 18;
% n = length(circle_fit_pts_fig_1{reference_point,1});
% hold on
% scatter(circle_fit_pts_fig_1{reference_point,1}(:,1),circle_fit_pts_fig_1{reference_point,1}(:,2))
% quiver(circle_fit_pts_fig_1{reference_point,1}(1:end-1,1),circle_fit_pts_fig_1{reference_point,1}(1:end-1,2),circle_fit_pts_fig_1{reference_point,10}(:,1),circle_fit_pts_fig_1{reference_point,10}(:,2),'b','autoscalefactor',1.2);
% quiver(circle_fit_pts_fig_1{reference_point,1}(1:end-1,1)+circle_fit_pts_fig_1{reference_point,8}(:,1),circle_fit_pts_fig_1{reference_point,1}(1:end-1,2)+circle_fit_pts_fig_1{reference_point,8}(:,2),circle_fit_pts_fig_1{reference_point,9}(:,2),-circle_fit_pts_fig_1{reference_point,9}(:,1),'k','autoscalefactor',0.3);
% quiver(circle_fit_pts_fig_1{reference_point,1}(1:end-1,1)+circle_fit_pts_fig_1{reference_point,8}(:,1),circle_fit_pts_fig_1{reference_point,1}(1:end-1,2)+circle_fit_pts_fig_1{reference_point,8}(:,2),circle_fit_pts_fig_1{reference_point,9}(:,1),circle_fit_pts_fig_1{reference_point,9}(:,2),'g','autoscalefactor',0.3); 
% 
% if(~isempty(circle_fit_pts_fig_1{reference_point,2}))
%     circle(circle_fit_pts_fig_1{reference_point,2}(1), circle_fit_pts_fig_1{reference_point,2}(2), circle_fit_pts_fig_1{reference_point,2}(3));
% end
% hold off

% figure(3);
% scatter(Pt_Ring{3}(n_ring_1).Location(:,1),Pt_Ring{3}(n_ring_1).Location(:,2))
% 
% figure(4);
% scatter(Pt_Ring{4}(n_ring_2).Location(:,1),Pt_Ring{4}(n_ring_2).Location(:,2))
% 
% figure(6)
%     reference_point_f1 = 43;
%     reference_point_f2 = 3;
%     scatter(circle_fit_pts_fig_1{reference_point_f1,1}(:,1),circle_fit_pts_fig_1{reference_point_f1,1}(:,2))
%     circle(circle_fit_pts_fig_1{reference_point_f1,2}(1), circle_fit_pts_fig_1{reference_point_f1,2}(2), circle_fit_pts_fig_1{reference_point_f1,2}(3));
%     hold on
%     scatter(circle_fit_pts_fig_2{reference_point_f2,1}(:,1)+50,circle_fit_pts_fig_2{reference_point_f2,1}(:,2)-150)
%     circle(circle_fit_pts_fig_2{reference_point_f2,2}(1)+50, circle_fit_pts_fig_2{reference_point_f2,2}(2)-150, circle_fit_pts_fig_2{reference_point_f2,2}(3));

% figure(7)
%     figures = [2,46];
%     scatter(Pt_Ring{3}(n_ring_1).Location(:,1), Pt_Ring{3}(n_ring_1).Location(:,2))
%     for i = 1 : length(figures)
%         reference_point = figures(i);
%         hold on    
%         if(~isempty(circle_fit_pts_fig_1{reference_point,2}))
%             scatter(circle_fit_pts_fig_1{reference_point,1}(:,1),circle_fit_pts_fig_1{reference_point,1}(:,2))
%             circle(circle_fit_pts_fig_1{reference_point,2}(1), circle_fit_pts_fig_1{reference_point,2}(2), circle_fit_pts_fig_1{reference_point,2}(3));
%         end
%     end

% figure(7)
% %     subplot(1,2,1)
%     title('Matching with orientation')
%     subtitle(['Alpha = ', num2str(Alpha)])
%     for i = 1 : length(match_non_fused)
%         hold on
%         if(any(match_non_fused(:,i)))
%             scatter(circle_fit_pts_fig_1{match_non_fused(3,i)}(:,1),circle_fit_pts_fig_1{match_non_fused(3,i)}(:,2))
%             scatter(circle_fit_pts_fig_2{match_non_fused(2,i)}(:,1)+50,circle_fit_pts_fig_2{match_non_fused(2,i)}(:,2)-150)
%             line([circle_fit_pts_fig_2{match_non_fused(2,i)}(1,1)+50,circle_fit_pts_fig_1{match_non_fused(3,i)}(1,1)],[circle_fit_pts_fig_2{match_non_fused(2,i)}(1,2)-150,circle_fit_pts_fig_1{match_non_fused(3,i)}(1,2)])
%         end
%     end
%     subplot(1,2,2)
%     title('Matching with orientation and fusion of segments')
%     subtitle(['Alpha = ', num2str(Alpha)])
%     for i = 1 : length(match_fused)
%         hold on
%         if(any(match_fused(:,i)))
%             scatter(Fused_points_f1{match_fused(3,i)}(:,1),Fused_points_f1{match_fused(3,i)}(:,2))
%             scatter(Fused_points_f2{match_fused(2,i)}(:,1)+50,Fused_points_f2{match_fused(2,i)}(:,2)-150)
%             line([Fused_points_f2{match_fused(2,i)}(round(length(Fused_points_f2{match_fused(2,i)})/2),1)+50,Fused_points_f1{match_fused(3,i)}(round(length(Fused_points_f1{match_fused(3,i)})/2),1)],[Fused_points_f2{match_fused(2,i)}(round(length(Fused_points_f2{match_fused(2,i)})/2),2)-150,Fused_points_f1{match_fused(3,i)}(round(length(Fused_points_f1{match_fused(3,i)})/2),2)])
%         end
%     end
    
% figure(8)
% %     subplot(1,2,1)
%     title('Matching with orientation and scoring')
%     subtitle(['Alpha = ', num2str(Alpha)])
%     for i = 1 : length(match_non_fused_scores)
%         hold on
%         if(any(match_non_fused_scores(1,i)))
%             scatter(circle_fit_pts_fig_1{i}(:,1),circle_fit_pts_fig_1{i}(:,2))
%             scatter(circle_fit_pts_fig_2{match_non_fused_scores(2,i)}(:,1)+50,circle_fit_pts_fig_2{match_non_fused_scores(2,i)}(:,2)-150)
%             line([circle_fit_pts_fig_2{match_non_fused_scores(2,i)}(1,1)+50, circle_fit_pts_fig_1{i}(1,1)], [circle_fit_pts_fig_2{match_non_fused_scores(2,i)}(1,2)-150, circle_fit_pts_fig_1{i}(1,2)])
%         end
%     end
%     subplot(1,2,2)
%     title('Matching with orientation and scorring and fusion of segments')
%     subtitle(['Alpha = ', num2str(Alpha)])
%     for i = 1 : length(match_fused_scores)
%         hold on
%         if(any(match_fused_scores(1,i)))
%             scatter(Fused_points_f1{i}(:,1),Fused_points_f1{i}(:,2))
%             scatter(Fused_points_f2{match_fused_scores(2,i)}(:,1)+50,Fused_points_f2{match_fused_scores(2,i)}(:,2)-150)
%             line([Fused_points_f2{match_fused_scores(2,i)}(1,1)+50, Fused_points_f1{i}(1,1)], [Fused_points_f2{match_fused_scores(2,i)}(1,2)-150, Fused_points_f1{i}(1,2)])
%         end
%     end

% dcm = datacursormode(fn);
% datacursormode on
% set(dcm, 'updatefcn', @myFunction)

function[match, curves] = get_match(circle_fit_pts_fig_1, circle_fit_pts_fig_2)
    for i = 1 : length(circle_fit_pts_fig_1) %Calculate distances   
        prim_angles = double.empty;
        min_prim = double.empty;

        for j = 1 : length(circle_fit_pts_fig_2)
            
            if((~isempty(circle_fit_pts_fig_1{i,2}) && ~isempty(circle_fit_pts_fig_2{j,2})) && (circle_fit_pts_fig_1{i,5} + circle_fit_pts_fig_2{j,5} == 1))
                curve_dist(i,j) = pdist2(circle_fit_pts_fig_1{i,2}(3),circle_fit_pts_fig_2{j,2}(3));
                
                if(length(circle_fit_pts_fig_1{i,1}) >= length(circle_fit_pts_fig_2{j,1}))
                    mother = circle_fit_pts_fig_1{i,6};
                    daught = circle_fit_pts_fig_2{j,6};
                else
                    mother = circle_fit_pts_fig_2{j,6};
                    daught = circle_fit_pts_fig_1{i,6};
                end

                for k = 1 : (length(mother.c)-length(daught.c))+1 %Calcule de l'erreur moyenne de la distance entre les angles des primitives. Ca fonctionne comme un tapis roulant entre la primitive la plus grande dite"mère" et la primitive la plus petite dite "fille" 
                    prim_angles(j,k) = mean(((mother.alpha(k:k+length(daught.alpha)-1).*mother.c(k:k+length(daught.c)-1))-(daught.alpha.*daught.c)).^2,'omitnan');                   
%                     prim_angles(j,k) = sum((mother.alpha(k:k+length(daught.alpha)-1).*mother.c(k:k+length(daught.c)-1)).*(daught.alpha.*daught.c)) / (norm(mother.alpha(k:k+length(daught.alpha)-1).*norm(mother.c(k:k+length(daught.c)-1))) * norm(daught.alpha.*daught.c));
%                     prim_angles{j,k} = xcorr((mother.alpha(k:k+length(daught.alpha)-1).*mother.c(k:k+length(daught.c)-1)),(daught.alpha.*daught.c))

                end

                min_prim(1,j) = min(prim_angles(j,prim_angles(j,:)>0,:));

            else
                curve_dist(i,j) = nan;
                min_prim(1,j) = 0;
            end
        end      

        if(~isnan(curve_dist(i,j))) %Find min
            [match(1,i),match(2,i)] = min(curve_dist(i,:));
            match(3,i) = i;
%             [~,match(3,i)] = find(curve_dist == match(1,i));
            dist = pdist2(circle_fit_pts_fig_1{i,1}(round(length(circle_fit_pts_fig_1{i,1})/2),:), circle_fit_pts_fig_2{j,1}(round(length(circle_fit_pts_fig_2{j,1})/2),:), 'euclidean');
            match(4,i) = dist;
        end
%         curves{1,i} = curve_dist(i,:);
%         curves{2,i} = prim_angles;
%         curves{3,i} = min_prim;      
%         curves{4,i} = curves{1,i}(1,:) + curves{3,i}(1,:); %final matching score
%         [curves{5,i},curves{6,i}] = min(curves{4,i});
        min_temp(i,:) = min_prim;
        Epsilon = curve_dist(i,:) + min_temp(i); %final matching score
        [curves(1,i),curves(2,i)] = min(Epsilon);
    end
% 
%     for i = 1 : length(match) %Remove doubles   
%         if (length(find(match(3,:) == match(3,i))) > 1)
%             get_num = find(match(3,:) == match(3,i));
%             get_min = find(match(1,:) == min(match(1,get_num)));
%             get_num(:,get_num == get_min) = [];
%             match(:,get_num) = 0;
%         end    
%     end
    disp(i)
    match = remove_doubles(match, match(1,:), match(2,:));
    curves = remove_doubles(curves, curves(1,:), curves(2,:));

%     for i = 1: length(match) %Try to find angles
%         angle = double.empty;
%         if(any(match(2,i)))
%             num = match(4,i);
%             lala = find((match(4,:) <= num+num*10/100) & (match(4,:) >= num-num*10/100));
%             lala2 = match(2:3,lala);
%             for j = 1 : length(lala)
%                 slope = (circle_fit_pts_fig_2{lala2(2,j),1}(round(length(circle_fit_pts_fig_2{lala2(2,j),1})/2),2) - circle_fit_pts_fig_1{lala2(1,j),1}(round(length(circle_fit_pts_fig_1{lala2(1,j),1})/2),2)) ./ (circle_fit_pts_fig_2{lala2(2,j),1}(round(length(circle_fit_pts_fig_2{lala2(2,j),1})/2),1) - circle_fit_pts_fig_1{lala2(1,j),1}(round(length(circle_fit_pts_fig_1{lala2(1,j),1})/2),1));
%                 angle = atand(slope);
%             end
%             match(5,i) = angle;
%         end
%     end
end


function[circle_fit_pts] = first_fit_circle(Pt_Ring_cropped,Pt_Ring, Figure, curvefig, Alpha)

    circle_fit_pts = cell.empty;
    for reference_point = 1 : length(curvefig)
        max_points = 3;
        pt_coord = double.empty;
        Pratt = double.empty;
        Q = inf;
        centroid = [0,0];

        while(true)       
            if (Q <= Alpha || (curvefig(reference_point,2) + (max_points)) > length(Pt_Ring_cropped))
                break;
            end
            pt = curvefig(reference_point,2)+(0:max_points);
            pt_coord = Pt_Ring_cropped(pt,1:2);
            
            Pratt = CircleFitByPratt(pt_coord); %Radius dans centers of fit circle
            r_pts = sqrt(((Pt_Ring_cropped(curvefig(reference_point,2)+(0:max_points),1))-Pratt(1)).^2+((Pt_Ring_cropped(curvefig(reference_point,2)+(0:max_points),2))-Pratt(2)).^2); %Radius of points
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

            d1 = pdist2(([Pratt(1),Pratt(2)]), centroid);
            d2 = pdist2(median(pt_coord),centroid);
            Phi = 1 + (d2./d1); %]1 ; C(x,y)[
            Gamma = ([Pratt(1), Pratt(2)]) - median(pt_coord);
            Omega = ([Pratt(1), Pratt(2)]) - (Gamma./Phi);
            in = inpolygon(Omega(:,1), Omega(:,2), Pt_Ring(:,1), Pt_Ring(:,2));

            circle_fit_pts{reference_point,1} = pt_coord; %Points fitted
            circle_fit_pts{reference_point,2} = Pratt; %Circle fitting
            circle_fit_pts{reference_point,3} = Q; %Quality of instability with standard deviation;
            circle_fit_pts{reference_point,4} = rmse; %Fitting error
            circle_fit_pts{reference_point,5} = in; %Convex or concave
            circle_fit_pts{reference_point,6} = Figure(pt(1:end-2),1:2);

        end       
    end
end

function[occurance, test_occu] = get_occurance(match)

test_occu = cell.empty;
GC = cell.empty;
GR = cell.empty;
occurance = cell.empty;
for i = 1 : length(match)        %PROBLEME ??
    for j = 1 : length(match)
        for k = 1 : length(match{j})
            if(any(match{j}(2,k)) && i~=j)
                test_occu{j,k} = match{i}(2,find(match{i}(2,:) == match{j}(2,k)));
            end
        end
    end
end

for i = 1 : length(test_occu)
    if(~isempty([test_occu{:,i}]))
        [GC{i},GR{i}] = groupcounts([test_occu{:,i}]');
        if(mean(GC{i})>1)
            occurance{1,i} = i;
            occurance{2,i} = GR{i}(GC{i} == max(GC{i}));
        end
    end
end
% occurance = cell2mat(occurance);
end

function[Fused_points] = Resolution(Pt_Ring_cropped, Pt_Ring, Figure, circle_fit_pts, curvefig)

    fuse = double.empty;
    Fused_points = cell.empty;
    centroid = [0,0];
    for i = 1 : length(circle_fit_pts)
        for j = 1 : length(circle_fit_pts)
            if(~isempty(circle_fit_pts{i,1}) && ~isempty(circle_fit_pts{j,1}))
                if (~isempty(find(~(circle_fit_pts{i,1}(1,:) - circle_fit_pts{j,1}),1)))
                    fuse(i,:) = [i,j];
                    break;
                end
            end
        end
    end
    
    for i = 1 : length(fuse)
    
        temp = curvefig(fuse(:,2) == i,2);
    
        if(~isempty(temp))
            
            get_points = unique(vertcat(circle_fit_pts{sort(find(fuse(:,2) == i),'descend'),1}), 'rows', 'legacy');
            Circle_fused = CircleFitByPratt(get_points);

            if(temp(1) + length(get_points) >= length(Pt_Ring_cropped))
                get_clust = temp(1)+(0:(length(Pt_Ring_cropped) - temp(1)));
            else
                get_clust = temp(1)+(0:length(unique(vertcat(get_points), 'rows', 'legacy'))-1); 
            end
%             disp(get_clust(1))
%             if((get_clust(1) + length(get_points)) > length(Pt_Ring_cropped))
%                 break;
%             end
            
            r_pts = sqrt(((Pt_Ring_cropped(get_clust,1))-Circle_fused(1)).^2+((Pt_Ring_cropped(get_clust,2))-Circle_fused(2)).^2); %Radius of points
            rmse = sqrt(var(r_pts-Circle_fused(3))); %Fitting error

            if (round(mean(r_pts) - Circle_fused(3),6) == 0)
                LambdaX = zeros(length(get_points),1);
            else
                LambdaX = (r_pts-Circle_fused(3))./abs(r_pts-Circle_fused(3)); %Instability of points around the circle
            end
    
            Q = std(LambdaX); %Quality of instability with standard deviation;

%             infit = fit(get_points(:,1), get_points(:,2),'poly2');
% 
%             if(infit.p1 > 0)
%                 outfit = 1;
%             elseif(infit.p1 < 0)
%                 outfit = -1;
%             end
            
            d1 = pdist2(([Circle_fused(1),Circle_fused(2)]), centroid);
            d2 = pdist2(median(get_points),centroid);
            Phi = 1 + (d2./d1); %]1 ; C(x,y)[
            Gamma = ([Circle_fused(1), Circle_fused(2)]) - median(get_points);
            Omega = ([Circle_fused(1), Circle_fused(2)]) - (Gamma./Phi);
            in = inpolygon(Omega(:,1), Omega(:,2), Pt_Ring(:,1), Pt_Ring(:,2));

            Fused_points{i,1} = get_points;
            Fused_points{i,2} = Circle_fused;
            Fused_points{i,3} = Q;
            Fused_points{i,4} = rmse;           
            Fused_points{i,5} = in;
            Fused_points{i,6} = Figure(get_clust(1:end-2),1:2);

    
        end
    end
end

function [match] = remove_doubles(match, min_match, idx_match)
    for i = 1 : length(match) %Remove doubles   
        if (length(find(idx_match == idx_match(i))) > 1)
            get_num = find(idx_match == idx_match(i));
            get_min = find(min_match == min(min_match(get_num)));
            get_num(:,get_num == get_min) = [];
            match(:,get_num) = 0;
        end    
    end
end

function [h,xunit, yunit] = circle(x,y,r)
    hold on
    th = 0:pi/100:2*pi;
    xunit = r * cos(th) + x;
    yunit = r * sin(th) + y;
    h = plot(xunit, yunit);
    hold off
end


function output_txt = myFunction(obj,event_obj)
    % Display the position of the data cursor
    % obj          Currently not used (empty)
    % event_obj    Handle to event object
    % output_txt   Data cursor text string (string or cell array of strings).
    
    pos = get(event_obj,'Position');
    
    % Import x and y
    x = get(get(event_obj,'Target'),'XData');
    y = get(get(event_obj,'Target'),'YData');
    
    % Find index
    index_x = find(x == pos(1));
    index_y = find(y == pos(2));
    index = intersect(index_x,index_y);
    
    % Set output text
    output_txt = {['X: ',num2str(pos(1),4)], ...
                  ['Y: ',num2str(pos(2),4)], ...
                  ['Index: ', num2str(index)]};
    
    % If there is a Z-coordinate in the position, display it as well
    if length(pos) > 2
        output_txt{end+1} = ['Z: ',num2str(pos(3),4)];
    end
end

function   [xc,yc,R,a] = circfit(x,y)
%
%   [xc yx R] = circfit(x,y)
%
%   fits a circle  in x,y plane in a more accurate
%   (less prone to ill condition )
%  procedure than circfit2 but using more memory
%  x,y are column vector where (x(i),y(i)) is a measured point
%
%  result is center point (yc,xc) and radius R
%  an optional output is the vector of coeficient a
% describing the circle's equation
%
%   x^2+y^2+a(1)*x+a(2)*y+a(3)=0
%
%  By:  Izhak bucher 25/oct /1991, 
    x=x(:); y=y(:);
   a=[x y ones(size(x))]\[-(x.^2+y.^2)];
   xc = -.5*a(1);
   yc = -.5*a(2);
   R  =  sqrt((a(1)^2+a(2)^2)/4-a(3));
end