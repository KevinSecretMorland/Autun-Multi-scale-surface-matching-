clear
close all
clc
tic
% 

N_model = {'539' ; '539b_a' ; '539b_b'; '539b_c'};
directory = '08-Oct-2015';

N_model = {'623_a' ; '623_b' ; '623_c'; '623_d'};
directory = '15-Oct-2015';
% 
N_model = {'545_ab' ; '545_c' ; '545_gh'; '545_d'; '545_e'; '545_f' ; '545_i' ; '545_jk'};
directory = '14-Oct-2015';

[Pt_Ring, Ring, n_Ring] = load_pcd(directory,N_model);
% Figure_caracterisation(N_model, Pt_Ring, n_Ring);

P1 = 3;
P2 = 4;

K = gauss_dist(t,5,18*pi,pi/4)-gauss_dist(t,10,15*pi,pi/4)+gauss_dist(t,2,10*pi,pi/4);
Figure_1 = create_synth(0,pi*30,0,-30,500,K);
K = -gauss_dist(t,5,11*pi,pi/4)+gauss_dist(t,10,14*pi,pi/4);
Figure_2 = create_synth(0,pi*30,0,-30,500,K);

scatter3(Figure_1(:,1), Figure_1(:,2), Figure_1(:,3))
hold on
scatter3(Figure_2(:,1)-30, Figure_2(:,2)+150, Figure_2(:,3))

num_rings = 1;
resolution = 10;
% Figure_1 = Pt_Ring{P1};
% Figure_2 = Pt_Ring{P2};
actual_ring_f1 = round(length(Figure_1)/2);

% X = [(Figure_1(actual_ring_f1).Location(50:100,1:2)),Figure_1(actual_ring_f1).Location(50:100,3)];
% Pt_Data = pointCloud(X);
% Figure_2 = Pt_Data;
% Figure_2 = Figure_1;
% Figure_2 = Pt_Ring{P2};

dist_ring = double.empty;
for i = 1 : length(Figure_2)

    dist_ring = [dist_ring,abs(mean(Figure_1(actual_ring_f1).Location(:,3))-mean(Figure_2(i).Location(:,3)))];

end



% pcwrite(Pt_Data,'C:/Users/k-secret/Desktop/Save_matlab_acquisition/Ring aquisition/Synth_test/synth_test_01.pcd')

[~,actual_ring_f2] = min(dist_ring);


% Figure_2 = Pt_Data.Location;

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
% Figure_1(actual_ring_f1).Location = Figure(P1).Data{actual_ring};
% Figure_2(actual_ring_f2).Location = Figure(P2).Data{actual_ring};
% 
% fprintf("Figures loaded successfully!")

disp("First Matching..")
% 
% figure
%     scatter(Figure_1(actual_ring_f1).Location(:,1), Figure_1(actual_ring_f1).Location(:,2))
%     hold on
%     scatter(Figure_2(actual_ring_f2).Location(:,1)+50, Figure_2(actual_ring_f2).Location(:,2)-150)
%     scatter(pts_match_f1(:,1),pts_match_f1(:,2))
%     scatter(pts_match_f2(:,1)+50,pts_match_f2(:,2)-150)

timeElapsed = toc;

[patch_f1, circle_fit_f1] = make_patchs(Figure_1, actual_ring_f1, num_rings, resolution);
[patch_f2, circle_fit_f2] = make_patchs(Figure_2, actual_ring_f2, num_rings, resolution);

patch_corr = double.empty;
for i = 1 : length(patch_f1)
    get_dist = double.empty;
    for j = 1 : length(patch_f2)
        dist_patch = patch_f1{1,i}+patch_f2{1,j};
        get_dist = [get_dist,min(dist_patch)]
    end
    [min_dist, idx_dist] = min(get_dist);
    patch_corr = [patch_corr;min_dist, patch_f1{2,i}, patch_f2{2,idx_dist}];
end


function[Patch,circle_fit] = make_patchs(Figure, actual_ring, num_rings, resolution)
    Patch = double.empty;
    k = 1;
    rings = actual_ring-num_rings:actual_ring+num_rings;
    for z = 1 : length(rings)
        actual_ring = rings(z);
        circle_fit{z} = first_fit_circle(Figure(actual_ring).Location);
    end

 a = cellfun(@size,circle_fit,'uni',false);
 maxa = max([a{:}]);
    toto = double.empty;
    for i = 1 : length(circle_fit)
        b = ones(1,maxa-length(circle_fit{i})).*nan;
        result = reshape([[circle_fit{i}{:,8}] , b],1,[]); %Normalize data
        toto = [toto;result];
    end
    for i = 1 : resolution : length(toto)
        if (i + resolution <= length(toto))
            Patch{1,k} = reshape(toto(:,i:i+resolution-1),1,[]);
            Patch{2,k} = i;
            k = k+1;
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

