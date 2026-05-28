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

for reference_point = 1 : size(N_model)

    Figure(reference_point) = load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{reference_point} '/HK-' N_model{reference_point} '_res_3.mat']);

end

Alpha = 1;

% Figure_1 = Figure(3).Data{n_ring_1}(437:570,:);
% Figure_2 = Figure(4).Data{n_ring_2}(48:159,:);

num_rings = 1;
min_rings = 100;
rings = min_rings : min_rings+num_rings-1;
match_non_fused = cell.empty;
match_non_fused_scores = cell.empty;

% for i  = 1 : num_rings
    
%     actual_ring = rings(i);
    actual_ring = 100;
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
    %circle_fit_pts_fig_1{i} = first_fit_circle(Pt_Ring{3}(actual_ring).Location, Pt_Ring{3}(actual_ring).Location, Figure_1, curvefig_1, Alpha);
    %circle_fit_pts_fig_2{i} = first_fit_circle(Pt_Ring{4}(actual_ring).Location, Pt_Ring{4}(actual_ring).Location, Figure_2, curvefig_2, Alpha);
    circle_fit_pts_fig_1 = first_fit_circle(Pt_Ring{3}(actual_ring).Location, Pt_Ring{3}(actual_ring).Location, Figure_1, curvefig_1, Alpha);
    circle_fit_pts_fig_2 = first_fit_circle(Pt_Ring{4}(actual_ring).Location, Pt_Ring{4}(actual_ring).Location, Figure_2, curvefig_2, Alpha);
    
    num_res = 20;
    for i = 1 : num_res
        resolution = 3*i;
        match{i} = get_match(circle_fit_pts_fig_1, circle_fit_pts_fig_2, resolution);
%     [match_non_fused{i},match_non_fused_scores{i}] = get_match(circle_fit_pts_fig_1{i}, circle_fit_pts_fig_2{i});
    end
    final_match = double.empty;
    for i = 2  : length(match)
        for j = 1 : length(match{1})
            if(ismember(match{1}(j,2:3),match{i}(:,2:3)) == [1 1])
                if(ismember(match{1}(j,2:3),final_match) == [0 0])
                    final_match = [final_match;match{1}(j,2:3), match{1}(j,4)];
                end
            end
        end
    end

    for i = 1 : length(final_match)
        dist1 = circle_fit_pts_fig_1{final_match(i,1),1}(round(length(circle_fit_pts_fig_1{final_match(i,1),1})/2),:);
        dist2 = circle_fit_pts_fig_2{final_match(i,2),1}(round(length(circle_fit_pts_fig_2{final_match(i,2),1})/2),:);
        chk_dist(i) = pdist2(dist1,dist2);
    end
    chk_linear = double.empty;
%     for i = 1 : length(chk_dist)
%         linear_dist = pdist2(chk_dist(i),chk_dist(:));
%         if (linear_dist<0.1)
%             chk_linear = [chk_linear;linear_dist(linear_dist<0.1)];
%         else
%             chk_linear = [chk_linear;linear_dist(linear_dist>0.1)];
%         end
%     end
    figure
    scatter(Pt_Ring{3}(100).Location(:,1), Pt_Ring{3}(100).Location(:,2))
    hold on
    scatter(Pt_Ring{4}(100).Location(:,1)+50, Pt_Ring{4}(100).Location(:,2)-150)
% end
function[match] = get_match(circle_fit_pts_fig_1, circle_fit_pts_fig_2, resolution)
    match = double.empty;
    for i = 1 : length(circle_fit_pts_fig_1)      
        score_dist = double.empty;
        for j = 1 : length(circle_fit_pts_fig_2)
            if(circle_fit_pts_fig_1{i,5} ~= circle_fit_pts_fig_2{j,5})
                score_dist(j) = abs(circle_fit_pts_fig_1{i,8} - circle_fit_pts_fig_2{j,8});          
            else
                score_dist(j) = inf;
            end        
        end
        [min_match(i), idx_match(i)] = min(score_dist(:));
        if(mod(i,resolution) == 0)       
            [min_mat,idx_mat] = min(min_match(:,min_match>0));
            match = [match;i,i-resolution+idx_mat, idx_match(i-resolution+idx_mat),min_mat];
            min_match = double.empty;
    %         [match(i,1), match(i,2)] = find(test==min_mat);
    %         test = double.empty;
        end       
    end
end
function[circle_fit_pts] = first_fit_circle(Pt_Ring_cropped,Pt_Ring, Figure, curvefig, Alpha)

    circle_fit_pts = cell.empty;
%     for reference_point = 1 : length(curvefig)
    for reference_point = 1 : length(Pt_Ring)
        max_points = 3;
        pt_coord = double.empty;
        Pratt = double.empty;
        Q = inf;
        rmse = 0;
        centroid = [0,0];

        while(true)       
%             if (Q <= Alpha || (curvefig(reference_point,2) + (max_points)) > length(Pt_Ring_cropped))
%                 break;
%             end
            if (Q <= Alpha || rmse >= 0.1 || (reference_point + (max_points)) > length(Pt_Ring_cropped))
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

            circle_fit_pts{reference_point,1} = pt_coord; %Points fitted
            circle_fit_pts{reference_point,2} = Pratt; %Circle fitting
            circle_fit_pts{reference_point,3} = Q; %Quality of instability with standard deviation;
            circle_fit_pts{reference_point,4} = rmse; %Fitting error
            circle_fit_pts{reference_point,5} = in; %Convex or concave
            circle_fit_pts{reference_point,6} = Figure(pt(1:end-2),1:2);
            circle_fit_pts{reference_point,7} = [normals;ang_normals];
            circle_fit_pts{reference_point,8} = ang_normals+(1./Pratt(3));
        end       
    end
    
end


  
function[out] = normalvector(pts)

    data = [pts(:,1), pts(:,2)];
    A = cov(data);
    [V, LAMBDA] = eig(A);
    [~,idx] = min(diag(LAMBDA));
    out = V(:,idx)./norm(V(:,idx));

end