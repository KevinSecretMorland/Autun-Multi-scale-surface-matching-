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
N_model = {'539' ; '539b_a' ; '539b_b'; '539b_c'};
directory = '08-Oct-2015';

N_model = {'623_a' ; '623_b' ; '623_c'; '623_d'};
directory = '15-Oct-2015';


[Pt_Ring, Ring, n_Ring] = load_pcd(directory,N_model);
% Figure_caracterisation(N_model, Pt_Ring, n_Ring);

P1 = 3;
P2 = 4;

num_rings = 50;
resolution = 15;
actual_ring_f1 = round(length(Pt_Ring{P1})/2);
% actual_ring_f2 = length(Pt_Ring{P2})-150;

dist_ring = double.empty;
for i = 1 : length(Pt_Ring{P2})

    dist_ring = [dist_ring,abs(mean(Pt_Ring{P1}(actual_ring_f1).Location(:,3))-mean(Pt_Ring{P2}(i).Location(:,3)))];

end

[~,actual_ring_f2] = min(dist_ring);

fprintf("Actual_Ring_f1 : %d\n", actual_ring_f1)
fprintf("Actual_Ring_f2 : %d\n", actual_ring_f2)
fprintf("Number of rings : %d\n", num_rings)
fprintf("Resolution : %d\n", resolution)

load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{P1} '_' directory '_ver1_2D.mat'])
figure(1)
imshow(fliplr(image2d))
load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{P2} '_' directory '_ver1_2D.mat'])
figure(2)
imshow(fliplr(image2d))



% disp("Loading for Figures...")
% 
% Figure = struct.empty;
% for reference_point = 1 : size(N_model)
%     Figure = [Figure; load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{reference_point} '/HK-' N_model{reference_point} '_res_3.mat'])];
% end
% Figure_1 = Figure(P1).Data{actual_ring};
% Figure_2 = Figure(P2).Data{actual_ring};
% 
% fprintf("Figures loaded successfully!")

disp("First Matching..")

if(length(Pt_Ring{P1})>length(Pt_Ring{P2}))
    Alpha = round(length(Pt_Ring{P2})/num_rings);
else
    Alpha = round(length(Pt_Ring{P1})/num_rings);
end

circle_fit_pts_fig_1 = first_fit_circle(Pt_Ring{P1}(actual_ring_f1).Location);
circle_fit_pts_fig_2 = first_fit_circle(Pt_Ring{P2}(actual_ring_f2).Location);
[score,get_score] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, actual_ring_f1, actual_ring_f2, "", false, false, false, "", resolution); %First matching
original_score = get_score;

disp("Matching on z..")
rings_f1 = actual_ring_f1+1:actual_ring_f1+num_rings;
rings_f2 = actual_ring_f2+1:actual_ring_f2+num_rings;
% rings_f1 = actual_ring_f1+1:Alpha:length(Pt_Ring{P1});
% rings_f2 = actual_ring_f2+1:Alpha:length(Pt_Ring{P2});
toto = double.empty;
zeros_match = double.empty;
for z = 1 : length(rings_f1)
    new_actual_ring_f1 = rings_f1(z);
    new_actual_ring_f2 = rings_f2(z);
%     Figure_1 = Figure(P1).Data{actual_ring};
%     Figure_2 = Figure(P2).Data{actual_ring};
    circle_fit_pred_fig_1 = first_fit_circle(Pt_Ring{P1}(new_actual_ring_f1).Location);
    circle_fit_pred_fig_2 = first_fit_circle(Pt_Ring{P2}(new_actual_ring_f2).Location);

    [~,get_pred] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, new_actual_ring_f1, new_actual_ring_f2, z, true, false, true, original_score,resolution);%Prediction

    [score,get_matched,lalatest] = dist_patch(circle_fit_pred_fig_1, circle_fit_pred_fig_2, Pt_Ring, P1, P2, new_actual_ring_f1, new_actual_ring_f2, z, false, true, "", get_pred, resolution);%True Matching
    toto = [toto,lalatest];
%     idx2 = [idx2,sum(toto(:,z) == 0)];
end

disp("Matching on -z..")
% rings_f1 = actual_ring_f1-num_rings:actual_ring_f1-1;
% rings_f2 = actual_ring_f2-num_rings:actual_ring_f2-1;
rings_f1 = actual_ring_f1-1:-1:actual_ring_f1-num_rings;
rings_f2 = actual_ring_f2-1:-1:actual_ring_f2-num_rings;
% rings_f1 = actual_ring_f1-1:-Alpha:10;
% rings_f2 = actual_ring_f2-1:-Alpha:10;
for z = 1 : min(length(rings_f1),length(rings_f2))
    new_actual_ring_f1 = rings_f1(z);
    new_actual_ring_f2 = rings_f2(z);
%     Figure_1 = Figure(P1).Data{actual_ring};
%     Figure_2 = Figure(P2).Data{actual_ring};
    circle_fit_pred_fig_1 = first_fit_circle(Pt_Ring{P1}(new_actual_ring_f1).Location);
    circle_fit_pred_fig_2 = first_fit_circle(Pt_Ring{P2}(new_actual_ring_f2).Location);

    [~,get_pred] = dist_patch(circle_fit_pts_fig_1, circle_fit_pts_fig_2, Pt_Ring, P1, P2, new_actual_ring_f1, new_actual_ring_f2, -z, true, false, true, original_score, resolution);%Prediction

    [score,get_matched,lalatest] = dist_patch(circle_fit_pred_fig_1, circle_fit_pred_fig_2, Pt_Ring, P1, P2, new_actual_ring_f1, new_actual_ring_f2, -z, false, true, "", get_pred,resolution);%True Matching
    toto = [toto,lalatest];
%     idx2 = [idx2,sum(toto(:,z) == 0)];
end

for i = 1 : size(toto,1)

    zeros_match = [zeros_match;sum(toto(i,:) <= 30)];

end

totosum = sum(toto,2);
[out_zeros,idx_zeros] = sort(zeros_match,'descend');
[out_sum,idx_sum] = sort(totosum,'ascend');
a = out_sum(1:2);
b = idx_sum(1:2);

pts_match_f1 = double.empty;
pts_match_f2 = double.empty;
for i = 1 : length(b)
    pts_match_f1 = [pts_match_f1; vertcat(circle_fit_pts_fig_1{get_score(b(i),2):get_score(b(i),2)+resolution,1})];
    pts_match_f2 = [pts_match_f2; vertcat(circle_fit_pts_fig_2{get_score(b(i),3):get_score(b(i),3)+resolution,1})];
end

figure
    scatter(Pt_Ring{P1}(actual_ring_f1).Location(:,1), Pt_Ring{P1}(actual_ring_f1).Location(:,2))
    hold on
    scatter(Pt_Ring{P2}(actual_ring_f2).Location(:,1)+50, Pt_Ring{P2}(actual_ring_f2).Location(:,2)-150)
    scatter(pts_match_f1(:,1),pts_match_f1(:,2))
    scatter(pts_match_f2(:,1)+50,pts_match_f2(:,2)-150)

timeElapsed = toc

function[score, get_score,lala2] = dist_patch(circle_fit_fig_1,circle_fit_fig_2, Pt_Ring, P1, P2, actual_ring_f1, actual_ring_f2, z, pred, lala, get_original_score, get_pred,resolution)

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
                        f1_f2_dist = [f1_f2_dist;sum(abs(Patch_f1+Patch_f2)),i,j];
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
                    f1_f2_dist = [f1_f2_dist;sum(abs(Patch_f1+Patch_f2)),i,j];
                end
            end
                [min_dist,idx_dist] = min(f1_f2_dist(:,1));    
                score = [score;min_dist, get_pred(f1_f2_dist(idx_dist,2),2), f1_f2_dist(idx_dist,3)];
        end
        lala2 = abs(get_pred(:,3)-score(:,3));

    end

    get_score = double.empty;
    for i = 1 : length(score)      
            if(pred == true)
                distances_P1 = sqrt(sum(bsxfun(@minus, Pt_Ring{1,P1}(1,actual_ring_f1+1).Location, circle_fit_fig_1{score(i,2),1}(1,:)).^2,2));
                distances_P2 = sqrt(sum(bsxfun(@minus, Pt_Ring{1,P2}(1,actual_ring_f2+1).Location, circle_fit_fig_2{score(i,3),1}(1,:)).^2,2));
                if(length(find(distances_P1==min(distances_P1)))>1)
                    distances_P1 = distances_P1(1);
                elseif(length(find(distances_P2==min(distances_P2)))>1)
                    distances_P2 = distances_P2(1);
                end
                Prediction = [find(distances_P1==min(distances_P1)),find(distances_P2==min(distances_P2))];
                get_score = [get_score;score(i,1),Prediction(:,1), Prediction(:,2)];

            elseif(pred == false)
                get_score = score;
            end     
    end
    
end

function[circle_fit_pts] = first_fit_circle(Pt_Ring)

    circle_fit_pts = cell.empty;
    [k,~] = convhull(Pt_Ring);
    for reference_point = 1 : length(Pt_Ring)
        max_points = 3;
        pt_coord = double.empty;
        Pratt = double.empty;
        Q = inf;
        rmse = 0;
        Alpha = 1;
        centroid = [0,0];

        while(true)       
            if (Q < Alpha || rmse >= 0.01 || (reference_point + (max_points)) > length(Pt_Ring))
                break;
            end
            pt = reference_point+(0:max_points);
            pt_coord = Pt_Ring(pt,1:3);
            
            Pratt = CircleFitByPratt(pt_coord(:,1:2)); %Radius dans centers of fit circle
            r_pts = sqrt(((Pt_Ring(reference_point+(0:max_points),1))-Pratt(1)).^2+((Pt_Ring(reference_point+(0:max_points),2))-Pratt(2)).^2); %Radius of points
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
            [normals,~] = normalvector(pt_coord);
            [~,tangente] = normalvector(pt_coord);
            ang_normals = (acos(normals(1)))*180/pi;
%             d1 = pdist2(([Pratt(1),Pratt(2)]), centroid);
%             d2 = pdist2(median(pt_coord(:,1:2)),centroid);
%             Phi = 1 + (d2./d1); %]1 ; C(x,y)[
%             Gamma = ([Pratt(1), Pratt(2)]) - median(pt_coord(:,1:2));
%             Omega = ([Pratt(1), Pratt(2)]) - (Gamma./Phi);
%             in = inpolygon(Omega(:,1), Omega(:,2), Pt_Ring(:,1), Pt_Ring(:,2));
% 
%             if(in == 0)
%                 in = -1;
%             end


            toto = mean(pt_coord(:,1:2))+normals';
            if(inpolygon(toto(1),toto(2),Pt_Ring(k,1),Pt_Ring(k,2)) == 1)
                normals = -normals;
                tangente = -tangente;
            end

            vec_mean_center = Pratt(1:2)-mean(pt_coord(:,1:2));
%             all(diag(vec_mean_center + normals) < distrib) || all(diag(vec_mean_center + normals) > -distrib)
            if(all(vec_mean_center + normals') > vec_mean_center)
                in = 1;
            else
                in = -1;
            end
            
            circle_fit_pts{reference_point,1} = Pt_Ring(pt,:); %Points fitted
            circle_fit_pts{reference_point,2} = Pratt; %Circle fitting
            circle_fit_pts{reference_point,3} = Q; %Quality of instability with standard deviation;
            circle_fit_pts{reference_point,4} = rmse; %Fitting error
            circle_fit_pts{reference_point,5} = in; %Convex or concave
%             circle_fit_pts{reference_point,6} = Figure(pt(1:end-2),1:2);
            circle_fit_pts{reference_point,6} = [vec_mean_center;tangente'];
            circle_fit_pts{reference_point,7} = [normals;ang_normals];
            circle_fit_pts{reference_point,8} = (ang_normals*(1./Pratt(3)))*in;
        end       
    end
    
end

function[] = Figure_caracterisation(N_model, Pt_Ring, n_Ring)
    for i = 1 : size(N_model,1)
        mkdir (['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i}]);
        Resolution = 3;
        Data = cell.empty;
    
        for j = 1 : n_Ring(i)
            Fig{i}{j} = [Pt_Ring{i}(j).Location(:,1), Pt_Ring{i}(j).Location(:,2), Pt_Ring{i}(j).Location(:,3)];        
            %Curvature caracterisation with or without centroid (true of false)
            [detO, c, alpha, prim_direction, Circle_Pratt_Radius] = curvatures(Fig{i}{j}, Resolution-1);
            Data{j} = table(c, alpha, prim_direction, Circle_Pratt_Radius, detO);
        end
        save(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_' num2str(Resolution) '.mat'], 'Data');
    end
end

function[normal,tangeante] = normalvector(pts)
    data = [pts(:,1), pts(:,2)];
%     data = data - repmat(mean(data,1),size(data,1),1);
    A = cov(data);
    [V, LAMBDA] = eig(A);
    [~,idx] = min(diag(LAMBDA));
    normal = V(:,idx)./norm(V(:,idx));
    [~,idx] = max(diag(LAMBDA));
    tangeante = V(:,idx)./norm(V(:,idx));

end