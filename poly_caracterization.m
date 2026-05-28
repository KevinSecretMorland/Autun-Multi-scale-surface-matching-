clear
close all
clc
F = cell.empty;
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
%     while(true)
%         for j = 1 : n_Ring(i)
%             Fig{i}{j} = [Pt_Ring{i}(j).Location(:,1), Pt_Ring{i}(j).Location(:,2), Pt_Ring{i}(j).Location(:,3)];        
%             %Curvature caracterisation with or without centroid (true of false)
%             [K_curve, Radius_1, Orientation_mat_t, detO, c, alpha, prim_direction, rho, theta, rho_theta_d, rho_theta, d1, d2, dim, Radius_2, Rough] = curvatures(Fig{i}{j}, Resolution-1);      
%             Data{j} = table(c, rho, theta, rho_theta, rho_theta_d, alpha, prim_direction, d1, d2, Radius_2, Rough, detO);
%         end
%         save(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_' num2str(Resolution) '.mat'], 'Data');
%         if ((mean(Data{j}.Rough) >= 0.9) || (mean(Data{j}.Rough) == watch) || (isnan(mean(Data{j}.Rough)) == 1))
%             disp(mean(Data{j}.Rough))
%             disp(Resolution)
%             Data = cell.empty;
%             break;
%         end
%         watch = (mean(Data{j}.Rough));
%         disp(mean(Data{j}.Rough))
%         Resolution = Resolution + 2;
%     end
% end

for i = 1 : size(N_model)

    Figure(i) = load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_3.mat']);

end

Figure_1 = Figure(3).Data;
Figure_2 = Figure(4).Data;
n_ring_1 = 100;
n_ring_2 = 100;

fn = figure(3);
scatter(Pt_Ring{3}(n_ring_1).Location(:,1),Pt_Ring{3}(n_ring_1).Location(:,2))
figure(4)
scatter(Pt_Ring{4}(n_ring_2).Location(:,1),Pt_Ring{4}(n_ring_2).Location(:,2))

dcm = datacursormode(fn);
datacursormode on
set(dcm, 'updatefcn', @myFunction)

[curvefig_1,idx_curve_1] = sort((180-Figure_1{n_ring_1}.alpha*180/pi).*Figure_1{n_ring_1}.c, 'descend');
[curvefig_2,idx_curve_2] = sort((180-Figure_2{n_ring_2}.alpha*180/pi).*Figure_2{n_ring_2}.c, 'descend');
% [curvefig_3,idx_curve_3] = sort((180-Figure_2{n_ring_2}.alpha*180/pi).*Figure_2{n_ring_2}.c, 'descend');

curvefig_1 = [curvefig_1,idx_curve_1,(1:length(Figure_1{n_ring_1}.alpha))'];
curvefig_2 = [curvefig_2,idx_curve_2,(1:length(Figure_2{n_ring_2}.alpha))'];
% curvefig_3 = [curvefig_3,idx_curve_3,(1:length(Figure_2{n_ring_2}.alpha))'];

% curvefig_1 = [curvefig_1(curvefig_1(:,1) >= 30 & curvefig_1(:,1) <= 150,:);curvefig_1(curvefig_1(:,1) <= -30 & curvefig_1(:,1) >= -150,:)];
curvefig_1 = sortrows(curvefig_1((curvefig_1(:,1) < 0),:),'descend');
% curvefig_1_concave = curvefig_1((curvefig_1(:,1) < 0),:);

curvefig_2 = sortrows(curvefig_2((curvefig_2(:,1) > 0),:),'descend');
% curvefig_3 = sortrows(curvefig_3((curvefig_3(:,1) < 0),:),'ascend');
% curvefig_2 = curvefig_2(:,1);

% curve_1 = curving(Pt_Ring{3}(n_ring_1), curvefig_1);
% curve_2 = curving(Pt_Ring{4}(n_ring_2), curvefig_2);
% n = 12;
% curve_2{1,n} = unique(curve_2{1,n}, 'rows');

get_carac_fig_2 = curving(Pt_Ring{4}(n_ring_2), curvefig_2);
fused_points_fig_2 = get_fused(get_carac_fig_2, curvefig_2);

get_carac_fig_1 = curving(Pt_Ring{3}(n_ring_1), curvefig_1);
fused_points_fig_1 = get_fused(get_carac_fig_1, curvefig_1);

% [test_curve,gof] = fit(curve_2{1,n}(:,1),curve_2{1,n}(:,2), 'poly2');

% reference_point = 6;
% fn = figure(5);
% hold on
% scatter(Pt_Ring{3}(n_ring_1).Location(curvefig_1(reference_point,2)+(1:length(curve_1{1,reference_point})),1),Pt_Ring{3}(n_ring_1).Location(curvefig_1(reference_point,2)+(1:length(curve_1{1,reference_point})),2))
% plot(Pt_Ring{3}(n_ring_1).Location(curvefig_1(reference_point,2)+(1:length(curve_1{1,reference_point})),1),curve_1{1,reference_point}) 
% hold off

dcm = datacursormode(fn);
datacursormode on
set(dcm, 'updatefcn', @myFunction)

% figure(6)
% for i = 1 : length(curve_1)
%     hold on
%     plot(Pt_Ring{3}(n_ring_1).Location(curvefig_1(i,2)+(1:length(curve_1{2,i})),1),curve_1{2,i}) 
%     hold off
% end
% 
% figure(7)
% for i = 1 : length(curve_2)    
%     hold on
% %     scatter(Pt_Ring{4}(n_ring_2).Location(curvefig_2(i,2)+(1:length(curve_2{2,i})),1),Pt_Ring{4}(n_ring_2).Location(curvefig_2(i,2)+(1:length(curve_2{2,i})),2))
%     plot(Pt_Ring{4}(n_ring_2).Location(curvefig_2(i,2)+(1:length(curve_2{2,i})),1),curve_2{2,i}) 
%     hold off
% end

figure(8)
n = 28;
scatter(get_carac_fig_2{1,n}(:,1),get_carac_fig_2{1,n}(:,2),'*r')
hold on
% plot(test_curve(:,1),test_curve(:,2),'b')
plot(get_carac_fig_2{2,n},get_carac_fig_2{1,n}(:,1),get_carac_fig_2{1,n}(:,2))

figure(9)
hold on
for i = 1 : length(fused_points_fig_2)
    if(~isempty(fused_points_fig_2{3,i}))
        scatter(fused_points_fig_2{3,i}(:,1), fused_points_fig_2{3,i}(:,2))
    end
end

figure(10)
hold on
for i = 1 : length(fused_points_fig_1)
    if(~isempty(fused_points_fig_1{3,i}))
        scatter(fused_points_fig_1{3,i}(:,1), fused_points_fig_1{3,i}(:,2))
    end
end

% match = zeros(length(fused_points_fig_1),length(fused_points_fig_2));
for i = 1 : length(fused_points_fig_1)
    for j = 1 : length(fused_points_fig_2)
        if(~isempty(fused_points_fig_1{7,i}) && ~isempty(fused_points_fig_2{7,j}))
%             match(i,j) = sqrt(mean((fused_points_fig_2{7,j}-fused_points_fig_1{7,i}).^2));
            D = pdist2(fused_points_fig_1{7,i},fused_points_fig_2{7,j}); % Distance calculation
            hab = max(min(D,[],2));% Directed from a to b
            hba = max(min(D));% Directed from b to a
            match(i,j) = max([hab,hba]);
% %             match{i,j} = hausdorff(fused_points_fig_2{7,j},fused_points_fig_1{7,i});
        else
            match(i,j) = nan;
        end
    end
%     disp(i)
    
    get_min(i) = nanmin(match(i,:));
end

for i = 1 : length(get_min)

    if (~isnan(get_min(i)))

        [ii(i),jj(i)] = find(match == get_min(i));

    end

end

figure(11)
n = fused_points_fig_2{1,24};
hold on
for i = 1 : length(n)
    plot(get_carac_fig_2{2,n(i)},get_carac_fig_2{1,n(i)}(:,1),get_carac_fig_2{1,n(i)}(:,2))
end
plot(fused_points_fig_2{4,n(i)},'b',fused_points_fig_2{3,n(i)}(:,1),fused_points_fig_2{3,n(i)}(:,2))

% desired_pts = get_carac_fig_2{2,28};
% x = 1:length(desired_pts);
% y = desired_pts(x);
% y = y';

% figure(12)
% for n = 1 : length(test_curve)
%     hold on
%     if (~isempty(test_curve{1,n}))
%         plot(test_curve{2,n},test_curve{1,n}(:,1),test_curve{1,n}(:,2))
%     hold off
%     end
% end

% 
% figure(7)
%     scatter(Pt_Ring{3}(n_ring_1).Location(curvefig_1(:,2),1),Pt_Ring{3}(n_ring_1).Location(curvefig_1(:,2),2))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SUPER IMPORTANT : UTILISATION DES GRADIENTS POUR DETECTER LES COURBURES
% INTERESSENTES.. LORSQUE LE GRADIENT CHUTE ON ARRETE ET ON CALCULE LE
% MAXIMUM PUIS ON FIT AVEC UN POLYNOME POUR OBTENIR UNE FORME GEOMETRIQUE
% MACROSCOPIQUE QUI VIENDRA COMPLETER OU NON LA COURBURE PRINCIPALE. DE
% FAIT ON PEUT MAINTENANT MATCHER EN MICRO, MACRO ET ULTRA MACRO.
%   lala = mean(diff(test_curve{1,7}(6:12,1)))
%   gradient(test_curve{1,7}(6:12,2),lala)


% function curve = curving(Ring, curvefig)
%     curve = cell.empty;
%     for reference_point = 1 : size(curvefig,1)
%         roughness = 0.0;
%         max_points = 1;
%         while(true)    
%             [p,S] = polyfit(Ring.Location(curvefig(reference_point,2)+(1:max_points),1),Ring.Location(curvefig(reference_point,2)+(1:max_points),2),2);
%             [f,delta] = polyval(p,Ring.Location(curvefig(reference_point,2)+(1:max_points),1),S);
%             roughness =  mean(abs(f-(Ring.Location(curvefig(reference_point,2)+(1:max_points),2))));
%             max_points = max_points+1;       
%             if (roughness > 0.4 || (curvefig(reference_point,2) + max_points > size(Ring.Location,1)))
%                 break;
%             end
%             curve{1,reference_point} = [Ring.Location(curvefig(reference_point,2)+(1:max_points-1),1),Ring.Location(curvefig(reference_point,2)+(1:max_points-1),2)];
%             curve{2,reference_point} = f;
%             curve{3,reference_point} = roughness;
%             curve{4,reference_point} = mean(delta);
%             curve{5,reference_point} = p;
%         end
%         
%     end
% end

function [curve] = curving(Ring, curvefig)
    curve = cell.empty;
    dist_fit = double.empty;
    
    for reference_point = 1 : size(curvefig,1)
        y = double.empty;
        sign = double.empty;
        max_points = 3;
%         lala = double.empty;
        while(true)    
            
            
            if (abs(sum(sign)) ~= 0 || curvefig(reference_point,2) + max_points+1 > size(Ring.Location,1))
                break;
            end

            [poly_estimation,gof] = fit(Ring.Location(curvefig(reference_point,2)+(0:max_points),1),Ring.Location(curvefig(reference_point,2)+(0:max_points),2), 'poly2');
            dist_fit = Ring.Location(curvefig(reference_point,2)+(0:max_points),2)-(poly_estimation.p1*(Ring.Location(curvefig(reference_point,2)+(0:max_points),1).^2)+poly_estimation.p2*Ring.Location(curvefig(reference_point,2)+(0:max_points),1)+poly_estimation.p3);

            x = linspace(0,100,100);
%             x = [0:length(Ring.Location(curvefig(reference_point,2)+(0:max_points),1))];
            y = poly_estimation(x);
%             var = zeros(length(toto),1);
            maxima = (-poly_estimation.p2)./(2*poly_estimation.p1);
            dist_maxima = [-100+(abs(maxima)),100+(abs(maxima))]; %distance btw maxima and [xmin, xmax]
%             for i = 1 : length(toto)
%                 disp(toto(i))
            if (round(dist_fit(max_points),6) < 0)
                sign(max_points) = -1;
            elseif (round(dist_fit(max_points),6) > 0)
                sign(max_points) = 1;
            elseif(round(dist_fit(max_points),6) == 0)
                sign(max_points) = 0;
            end
%             lala(max_points-2) = (sum(sign));
%             end
            
%             if (gof.rmse > 0.5)
%                 break;
%             end

%             end

           
%             disp(size(toto))
%             disp(size(sign))
%             disp(size(var))
            

%             i = 1;
%             max_points = 1;
%             toto2 = double.empty;
%             lala = double.empty;
%             while (true)
%                 if(max_points >= length(var))
%                    break;
%                 end
%                 if(var(i) == var(max_points))
%                     max_points = max_points + 1;
%                     disp(var)
%                     disp(max_points)
%                 else
%                     if(i+max_points == 2)
%                         [toto2,lala] = fit(Ring.Location(curvefig(reference_point,2)+(i:max_points),1),Ring.Location(curvefig(reference_point,2)+(i:max_points),2),'poly1');
%                     elseif(i+max_points > 2)
%                         [toto2,lala] = fit(Ring.Location(curvefig(reference_point,2)+(i:max_points),1),Ring.Location(curvefig(reference_point,2)+(i:max_points),2),'poly2');
%                     end
%                     i = max_points;
%                     disp(i)
%                     max_points = 1;
%                     break;
%                 end
% 
%             end
%             x = Ring.Location(curvefig(reference_point,2)+(1:max_points),1);
%             y = Ring.Location(curvefig(reference_point,2)+(1:max_points),2);
%             init = 1;
%             temp = 1;
%             seg = cell.empty;
%             for j = 1 : length(x)
% %                 disp(length(x))
% %                 disp(j)
%                 get_diff = mean(diff(x(init:j+2)));
%                 nabla = gradient(y(init:j+2),get_diff);
%                 [pks,locs] = findpeaks(nabla);
%                 if ( length(locs) == 1 )
%                     % Tu places nabla et [x,y] dans une variable
%                     seg{temp,1} = nabla;
%                     seg{temp,2} = [x(init:j+2),y(init:j+2)];
%                     % init prend la valeur de j
%                     init = j;
%                     temp = temp+1;
%                 end
% 
%             end
            
            curve{1,reference_point} = [Ring.Location(curvefig(reference_point,2)+(0:max_points),1),Ring.Location(curvefig(reference_point,2)+(0:max_points),2)];
            curve{2,reference_point} = poly_estimation;
            curve{3,reference_point} = gof;
            curve{4,reference_point} = dist_fit;
            curve{5,reference_point} = (gradient(gradient(y,x),x) ./(1+gradient(y,x).^2).^1.5); %curvature
            curve{6,reference_point} = maxima; %maxima of curvature
            curve{7,reference_point} = dist_maxima;
            
            max_points = max_points+1; 
%             curve{4,reference_point} = [round(dist_fit,16)];
%             curve{5,reference_point} = sum(sign);
%             curve{6,reference_point} = lala;
            
        end

%         for i = 1 : size(curve,1)
%             for j = 1 : size(curve,2)
%                 if (length(curve{i,j}) == 0)
%                     curve{i,j} = 0;
%                 end
%             end
%         end
        
        

%         curve{5,reference_point} = seg;       
    end
    
    
end

function[fused_point] = get_fused(test_curve, curvefig)

fuse = double.empty;
fused_point = double.empty;
number_points = double.empty;
for i = 1 : length(test_curve)
    for j = 1 : length(test_curve)
        %find(~(test_curve{1,n(i)}(1,:)-test_curve{1,n(j)}))
        if(~isempty(test_curve{1,i}) && ~isempty(test_curve{1,j}))
            if (~isempty(find(~(test_curve{1,i}(1,:) - test_curve{1,j}),1)))
                fuse(i,:) = [i,j];
                break;
            end
        end
    end
end

for i = 1 : length(fuse)

    [fused_point{1,i},~] = sort(find(fuse(:,2) == i),'descend');

    temp = curvefig(find(fuse(:,2) == i),2);
    get_points = double.empty;
    poly_estimation = double.empty;
    gof = double.empty;
    dist_fit = double.empty;
    curvature = double.empty;
    maxima = double.empty;
    dist_maxima = double.empty;

    if(~isempty(temp))
        
        get_points = unique(vertcat(test_curve{1,fused_point{1,i}}), 'rows', 'legacy');
        [poly_estimation,gof] = fit(get_points(:,1), get_points(:,2),'poly2');
        dist_fit = get_points(:,2)-(poly_estimation.p1*(get_points(:,1).^2)+poly_estimation.p2*get_points(:,1)+poly_estimation.p3);
        get_clust = temp(1)+(0:length(unique(vertcat(test_curve{1,fused_point{1,i}}), 'rows', 'legacy'))-3);     

        fused_point{2,i} = get_clust;
        
        x = linspace(0,100,100);
%         x = [0:length(get_points(:,1))];
        y = poly_estimation(x);
        curvature = (gradient(gradient(y,x),x) ./(1+gradient(y,x).^2).^1.5); %curvature
        maxima = (-poly_estimation.p2)./(2*poly_estimation.p1);
        dist_maxima = [-100+(abs(maxima)),100+(abs(maxima))]; %distance btw maxima and [xmin, xmax]
    end

    fused_point{3,i} = get_points;
    fused_point{4,i} = poly_estimation;
    fused_point{5,i} = gof;
    fused_point{6,i} = dist_fit;
    fused_point{7,i} = curvature;
    fused_point{8,i} = maxima; %maxima of curvature
    fused_point{9,i} = dist_maxima;

end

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

function [R,M,k] = circumcenter(A,B,C)
% Center and radius of the circumscribed circle for the triangle ABC
%  A,B,C  3D coordinate vectors for the triangle corners
%  R      Radius
%  M      3D coordinate vector for the center
%  k      Vector of length 1/R in the direction from A towards M
%         (Curvature vector)
  D = cross(B-A,C-A);
  b = norm(A-C);
  c = norm(A-B);
  if nargout == 1
    a = norm(B-C);     % slightly faster if only R is required
    R = a*b*c/2/norm(D);
    if norm(D) == 0
      R = Inf;
    end
    return
  end
  E = cross(D,B-A);
  F = cross(D,C-A); 
  G = (b^2*E-c^2*F)/norm(D)^2/2;
  M = A + G;
  R = norm(G);  % Radius of curvature
  if R == 0
    k = G;
  elseif norm(D) == 0
    R = Inf;
    k = D;
  else
    k = G'/R^2;   % Curvature vector
  end
end

function [L,R,k] = curvature(X)
% Radius of curvature and curvature vector for 2D or 3D curve
%  [L,R,k] = curvature(X)
%   X:   2 or 3 column array of x, y (and possibly z) coordiates
%   L:   Cumulative arc length
%   R:   Radius of curvature
%   k:   Curvature vector
% The scalar curvature value is 1./R
% Version 2.6: Calculates end point values for closed curve
  N = size(X,1);
  dims = size(X,2);
  if dims == 2
    X = [X,zeros(N,1)];  % Use 3D expressions for 2D as well
  end
  L = zeros(N,1);
  R = NaN(N,1);
  k = NaN(N,3);
  for i = 2:N-1
    [R(i),~,k(i,:)] = circumcenter(X(i,:)',X(i-1,:)',X(i+1,:)');
    L(i) = L(i-1)+norm(X(i,:)-X(i-1,:));
  end
  if norm(X(1,:)-X(end,:)) < 1e-10 % Closed curve. 
    [R(1),~,k(1,:)] = circumcenter(X(end-1,:)',X(1,:)',X(2,:)');
    R(end) = R(1);
    k(end,:) = k(1,:);
    L(end) = L(end-1) + norm(X(end,:)-X(end-1,:));
  end
  i = N;
  L(i) = L(i-1)+norm(X(i,:)-X(i-1,:));
  if dims == 2
    k = k(:,1:2);
  end
end
%%
function [dh] = hausdorff( A, B) 
if(size(A,2) ~= size(B,2)) 
    fprintf( 'WARNING: dimensionality must be the same\n' ); 
    dist = []; 
    return; 
end
dh = max(compute_dist(A, B), compute_dist(B, A));
end
%% Compute distance
function[dist] = compute_dist(A, B) 
m = size(A, 1); 
n = size(B, 1); 
dim= size(A, 2); 
for k = 1:m 
    C = ones(n, 1) * A(k, :); 
    D = (C-B) .* (C-B); 
    D = sqrt(D * ones(dim,1)); 
    dist(k) = min(D); 
end
dist = max(dist);
end
