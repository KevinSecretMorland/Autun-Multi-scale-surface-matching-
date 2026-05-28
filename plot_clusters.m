clear
close all

load fisheriris;
rng('default');
N_model = 1;
N = 89;
N_Ring = 156;
xy_psk = double.empty;



% Pt_Slice = pointCloud.empty;
Pt_Ring = pointCloud.empty;

% slice = dir(['C:/Users/Kevin_S/Desktop/plot code/Slice aquisition/HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Slice_*']);
% n_Slice = numel(slice);

ring = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Ring_*']);
n_Ring = numel(ring);

Pt_Data = pcread(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition\Pcd aquisition\HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Pcd_Data_' num2str(N_model) '.pcd']);

Ring_mat = struct('labels',[],'labels_curves',[],'numClusters',[],'numClusters_curves',[],'members',[],'DetO',[],'K_curve',[],'Radius',[],'O',{},'angle',[],'indices',[],'curvative',[],'cluster_num',{}, 'geometric_cluster',[], 'cluster_size', [], 'Radius_poly', [], 'cluster_num_poly', {}, 'cluster_poly', [], 'cluster_size_poly', {}, 'y_poly', {}, 'err', {});
% Slice_mat = struct('labels',[],'numClusters',[],'DetO',[],'K_curve',[],'O',{},'Radius',[],'angle',[],'indices',[],'curvative',[]);

for i = 1 : n_Ring

    Pt_Ring(i) = pcread(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition\HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Ring_' num2str(i) '.pcd']);
    Ring_mat(i) = load(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(N_model) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(i) '.mat']);

end

% for i = 1 : n_Slice
% 
%     Pt_Slice(i) = pcread(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Slice aquisition\HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Slice_' num2str(i) '.pcd']);
%     Slice_mat(i) = load(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Slice aquisition/HK-44' num2str(N_model) '_01-Oct-2015_ver1_points/Data_Slice_' num2str(i) '.mat']);
% 
% end

% tf_Slice = ispolycw(Pt_Slice(1).Location(:,1),Pt_Slice(1).Location(:,2)); %Check if clockwise
% tf_Ring = ispolycw(Pt_Ring(1).Location(:,1),Pt_Ring(1).Location(:,2)); %Check if clockwise

[red_Ring, green_Ring, blue_Ring] = disp_mat(Pt_Ring, Ring_mat);
% [red_Slice, green_Slice, blue_Slice] = disp_mat(Pt_Ring, Ring_mat);

%Plot pointcloud Ring + neightbors
% figure
% pcshow(Pt_Slice(N), 'MarkerSize', 50)
% hold on
% plot3(point(Disp,1),point(Disp,2),point(Disp,3),'*r')

% %Centroid
% plot3(Ring_mat(N_Ring).centroid(1),Ring_mat(N_Ring).centroid(2), ...
%     mean(Ring_mat(3).point(:,3)),'*g') 

% Plot neighborhood points
% plot3(Data_Ring(N_Ring).Location(Ring_mat(N_Ring).indices(:,Disp),1), ...
%     Data_Ring(N_Ring).Location(Ring_mat(N_Ring).indices(:,Disp),2), ...
%     Data_Ring(N_Ring).Location(Ring_mat(N_Ring).indices(:,Disp),3),'*')

% plot3(red{1},red(:,2),red(:,3),'*r')
% plot3(green(:,1),green(:,2),green(:,3),'*g')  
    
% plot3(red_Slice(1,:),red_Slice(2,:),red_Slice(3,:),'*r')
% plot3(green_Slice(1,:),green_Slice(2,:),green_Slice(3,:),'*g')
% plot3(blue_Slice(1,:),blue_Slice(2,:),blue_Slice(3,:),'*b')
% legend('Point Cloud','Query Point','Nearest Neighbors','Location','southoutside','Color',[1 1 1])
% hold off

% figure
% pcshow(Pt_Ring(N), 'MarkerSize', 50)
% hold on
% plot3(red_Ring(1,:),red_Ring(2,:),red_Ring(3,:),'*r')
% plot3(green_Ring(1,:),green_Ring(2,:),green_Ring(3,:),'*g')
% plot3(blue_Ring(1,:),blue_Ring(2,:),blue_Ring(3,:),'*b')
% legend('Point Cloud','Query Point','Nearest Neighbors','Location','southoutside','Color',[1 1 1])
% hold off

% figure
% % [labels,numClusters] = pcsegdist(Pt_Data,0.8);
% % Data = load(['C:/Users/Kevin_S/Desktop/Scan_corrig/Données brutes/Scan Autun 01-10-2015/HK-44' num2str(1) '_01-Oct-2015_ver1_points']);
% % [idx,C] = kmeans([Data.X3, Data.Y3, Data.Z3],3);
% [labels,numClusters] = pcsegdist(Pt_Ring(N_Ring),1.2);
% pcshow(Pt_Ring(N_Ring).Location,labels, 'MarkerSize', 50)
% pcshow(Pt_Ring(N_Ring).Location,Ring_mat(N_Ring).labels, 'MarkerSize', 50)
% colormap(hsv(numClusters))
% title('Point Cloud Clusters')


cluster_max_ring = find([Ring_mat(:).cluster_size] == round(mean([Ring_mat(:).cluster_size])));
cluster_max_ring_poly = find([Ring_mat(:).cluster_size_poly] == round(max([Ring_mat(:).cluster_size_poly])));
N_Ring = cluster_max_ring(round(size(cluster_max_ring,2)/2));
N_Ring_poly = cluster_max_ring_poly(round(size(cluster_max_ring_poly,2)));

for i = 1 : n_Ring
    for j = 1 : Ring_mat(i).cluster_size_poly
        cluster_poly = find(Ring_mat(i).cluster_poly == j);
        Mat_cluster_poly{i,j}= Pt_Ring(i).Location(cluster_poly,:);
    end
end

% N_Ring = [find([Ring_mat(:).cluster_size_poly] == max([Ring_mat(:).cluster_size_poly]))];

figure(1)
    % pcshow(Pt_Ring(N_Ring), 'MarkerSize', 50)
    cc = jet(Ring_mat(N_Ring_poly).cluster_size_poly);
    n_cluster = 1;
    sgtitle(['Point cloud ring ', num2str(N_Ring_poly), ' from figure ', num2str(N_model)], 'interpreter', 'latex');
    subplot(2,2,1)
    hold on
    for i = 1 : Ring_mat(N_Ring_poly).cluster_size_poly  
        scatter3(Mat_cluster_poly{N_Ring_poly,i}(:,1),Mat_cluster_poly{N_Ring_poly,i}(:,2),Mat_cluster_poly{N_Ring_poly,i}(:,3),'*', 'color', cc(i,:));
    end
    % plot(Pt_Ring(N_Ring).Location(1:50,1),Ring_mat(159).y1);
    subtitle(['Global pointcloud'], 'interpreter', 'latex');
    hold off
    
    subplot(2,2,2)
    hold on
    for i = 1 : Ring_mat(N_Ring_poly).cluster_size_poly
    %     scatter(Mat_cluster{N_Ring,i}(:,1),Mat_cluster{N_Ring,i}(:,2),'*')
        
        plot(Mat_cluster_poly{N_Ring_poly,i}(:,1),Ring_mat(N_Ring_poly).y_poly{i})
        err{i} = (Mat_cluster_poly{N_Ring_poly,i}(:,2))-Ring_mat(N_Ring_poly).y_poly{i};
        T{i} = table(Mat_cluster_poly{N_Ring_poly,i}(:,1),Mat_cluster_poly{N_Ring_poly,i}(:,2),Ring_mat(N_Ring_poly).y_poly{i},err{i},'VariableNames',{'X','Y','Fit','FitError'});
        Legend{i} = ['cluster ', num2str(i)];
    end
        legend(Legend)
        subtitle(['Segmented point cloud with Polynomial Regression in 3rd degree'], 'interpreter', 'latex');
    hold off
    
    h = subplot(2,2,3);
    hPos = get(gca, 'Position');  
    hPos(1,4) = hPos(1,4)/1.1;              % reduce the height by half
    hPos(1,2) = hPos(1,2) + hPos(1,4)-0.30;
    hPos(1,1) = hPos(1,1)*1.7;
    hPos(1,3) = hPos(1,3) - 0.175;
    subplot(2,2,3)
    axis off
    uitable('Data',T{n_cluster}{:,:},'ColumnName',T{n_cluster}.Properties.VariableNames,'RowName',T{n_cluster}.Properties.RowNames,'Units', 'Normalized', 'Position', hPos);
    subtitle(['Table with X and Y parmeters and their fit error on the cluster ', num2str(n_cluster)], 'interpreter', 'latex');

    subplot(2,2,4)
    hold on
    scatter(Mat_cluster_poly{N_Ring_poly,n_cluster}(:,1),Mat_cluster_poly{N_Ring_poly,n_cluster}(:,2));
    plot(Mat_cluster_poly{N_Ring_poly,n_cluster}(:,1),Ring_mat(N_Ring_poly).y_poly{n_cluster})
    plot(Mat_cluster_poly{N_Ring_poly,n_cluster}(:,1),Ring_mat(N_Ring_poly).y_poly{n_cluster}+2*err{n_cluster},'m--',Mat_cluster_poly{N_Ring_poly,n_cluster}(:,1),Ring_mat(N_Ring_poly).y_poly{n_cluster}-2*err{n_cluster},'b--')
    hold off
    subtitle(['Polynomial regression curve of the cluster ', num2str(n_cluster), ' with error estimate interval'], 'interpreter', 'latex');
    t.FontSize = 16;

for i = 1 : n_Ring
    for j = 1 : Ring_mat(i).cluster_size
        cluster = find(Ring_mat(i).geometric_cluster == j);
        Mat_cluster{i,j}= Pt_Ring(i).Location(cluster,:);
    end
end

% N_Ring = [find([Ring_mat(:).cluster_size_poly] == max([Ring_mat(:).cluster_size_poly]))];

figure(2)
    % pcshow(Pt_Ring(N_Ring), 'MarkerSize', 50)
    
    sgtitle(['Point cloud ring ', num2str(N_Ring), ' from figure ', num2str(N_model)], 'interpreter', 'latex');
    subplot(3,1,1)
    hold on
    scatter(Pt_Ring(N_Ring).Location(:,1), Pt_Ring(N_Ring).Location(:,2))
    % plot(Pt_Ring(N_Ring).Location(1:50,1),Ring_mat(159).y1);
    subtitle(['Global pointcloud'], 'interpreter', 'latex');
    hold off
    
    subplot(3,1,2)
    cc = jet(Ring_mat(N_Ring).cluster_size);
    hold on
    for i = 1 : Ring_mat(N_Ring).cluster_size  
        scatter3(Mat_cluster{N_Ring,i}(:,1),Mat_cluster{N_Ring,i}(:,2),Mat_cluster{N_Ring,i}(:,3),'*', 'color', cc(i,:));       
    end    
    subtitle(['Segmented point cloud with detached trinomes'], 'interpreter', 'latex');
    hold off

    subplot(3,1,3)
    scatter(Pt_Ring(N_Ring).Location(:,1), Pt_Ring(N_Ring).Location(:,2))
    hold on
    cc = jet(Ring_mat(N_Ring).cluster_size);
    hold on
    for i = 1 : Ring_mat(N_Ring).cluster_size 
        corners{i} = Mat_cluster{N_Ring,i}([1;end],1:2);
        plot(corners{i}(:,1),corners{i}(:,2));  
    end 
     
    subtitle(['Segmented point cloud corners with detached trinomes'], 'interpreter', 'latex');

centroid = mean([Pt_Ring(N_Ring).Location(1:1:end,1),Pt_Ring(N_Ring).Location(1:1:end,2)]);
x = (Pt_Ring(N_Ring).Location(1:1:end,1)) - centroid(1);
y = (Pt_Ring(N_Ring).Location(1:1:end,2)) - centroid(2);
corrected_centroid = mean([x,y]);
dy = gradient(y);
dx = gradient(x);
adx = atan2d(dx,1); %Angle of gradient x
ady = atan2d(-dy,1); %Angle of gradient y
gradxy = adx./ady; %Angle of gradient in term of y
% gradxy2 = -dx./dy; % Only gradient in term of y

figure(3)
sgtitle(['Point cloud ring ', num2str(N_Ring), ' from figure ', num2str(N_model)], 'interpreter', 'latex');
sgtitle(['Point cloud ring ', num2str(N_Ring), ' from figure ', num2str(N_model)], 'interpreter', 'latex');
subplot(2,2,1)
pks_xy = findpeaks(gradxy,'MinPeakProminence',2);
findpeaks(gradxy,'MinPeakProminence',2)



for i = 1 : size(pks_xy,1)
    index_psk(i) = find(gradxy == pks_xy(i));
end
xy_psk = [x(index_psk), y(index_psk)];

subplot(2,2,3)
plot(x,y)
hold on
scatter(xy_psk(:,1), xy_psk(:,2))
hold off

for i = 1 : 1 : size(gradxy)
    if (gradxy(i) <= 0)
        if(i == size(gradxy,1))
            covarXY(i) = [cov(gradxy(i-2:i))]; %tous les 5
        elseif(i == 1)
            covarXY(i) = [cov(gradxy(i:i+2))]; %tous les 5
        else
            covarXY(i) = [cov(gradxy(i-1:i+1))]; %tous les 5
        end
    else
        gradyx = ady./adx;
        if(i == size(gradyx,1))
            covarYX(i) = [cov(gradyx(i-2:i))]; %tous les 5
        elseif(i == 1)
            covarYX(i) = [cov(gradyx(i:i+2))]; %tous les 5
        else
            covarYX(i) = [cov(gradyx(i-1:i+1))]; %tous les 5
        end
    end
end
subplot(2,2,2)
pks_yx = findpeaks(gradyx,'MinPeakProminence',2);
findpeaks(gradyx,'MinPeakProminence',2)

for i = 1 : size(pks_yx,1)
    index_psk(i) = find(gradyx == pks_yx(i));
end
yx_psk = [x(index_psk), y(index_psk)];

subplot(2,2,4)
plot(x,y)
hold on
scatter(yx_psk(:,1), yx_psk(:,2))
hold off

pseudo_clustXY = find(covarXY >= 0.1 & covarXY <= 0.5);
pseudo_clustYX = find(covarYX >= 0.1 & covarYX <= 50);
% covar = nonzeros(covar);
% cov(toto(14:19)); %tous les 5

temp = double.empty;
k = 1;
for i = 1 : max(pseudo_clustXY)  
    if(i == pseudo_clustXY(k))
        k = k+1;
        if(i == max(pseudo_clustXY))
            temp(:,i) = i-2:i;
        else
            temp(:,i) = i-1:i+1;
        end
    end
end
pseudo_clustXY = unique(nonzeros(temp));
coord_clustXY = [x(pseudo_clustXY),y(pseudo_clustXY)];

temp = double.empty;
k = 1;
for i = 1 : max(pseudo_clustYX)  
    if(i == pseudo_clustYX(k))
        k = k+1;
        if(i == max(pseudo_clustYX))
            temp(:,i) = i-2:i;
        else
            temp(:,i) = i-1:i+1;
        end
    end
end
pseudo_clustYX = unique(nonzeros(temp));
coord_clustYX = [x(pseudo_clustYX),y(pseudo_clustYX)];

figure(4)
quiver(x,y,-dy,dx);
hold on; plot( x, y)
scatter(coord_clustXY(:,1),coord_clustXY(:,2),'*', 'b')
scatter(coord_clustYX(:,1),coord_clustYX(:,2),'*', 'r')
scatter(centroid(1),centroid(2))
scatter(corrected_centroid(1), corrected_centroid(2))
hold off

for i = 1 : Pt_Ring(N_Ring).Count

    if (i+10 > Pt_Ring(N_Ring).Count)
        kernel{i} = [Pt_Ring(N_Ring).Location(i:Pt_Ring(N_Ring).Count,1:2)];
        [Radius_poly_kernel(i), y_poly_kernel{i}, err_kernel{i}, xCenter(i), yCenter(i)] = Prim_caracteristics_poly_kernel(kernel{i});
        break
    end
    if(i > 5)
        kernel{i} = [Pt_Ring(N_Ring).Location(i-5:i+4,1:2)];
        [Radius_poly_kernel(i), y_poly_kernel{i}, err_kernel{i}, xCenter(i), yCenter(i)] = Prim_caracteristics_poly_kernel(kernel{i});

        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%         angle = (atan2(norm(cross(kernel{t}(1:3,(1:2)),kernel{t}(3:5,(1:2)))), dot(kernel{t}(1:3,(1:2)),kernel{t}(3:5,(1:2)))))*360/pi;
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    end
%         if(cov(Radius_poly_kernel(i:i+1)) > 1)
%             kernel_clust{i} = kernel{i};
%         end
end

% Radius_poly_kernel = Radius_poly_kernel./max(Radius_poly_kernel); %Normalized Radius_poly_kernel

for i = 1 : size(Radius_poly_kernel,2)
    if (i > 1)
        toto(i,:) = cov(Radius_poly_kernel(i-1:i));
    end
end


figure(5)
plot(Radius_poly_kernel)
hold on
% pks = findpeaks(-Radius_poly_kernel);
pks = findpeaks(-Radius_poly_kernel, "MinPeakDistance",5);
findpeaks(-Radius_poly_kernel, "MinPeakDistance",5);
lala = findpeaks(Radius_poly_kernel, 'MinPeakProminence',10);
findpeaks(Radius_poly_kernel, 'MinPeakProminence',10)
% findpeaks(-Radius_poly_kernel);
% [tf] = islocalmin(Radius_poly_kernel);
hold off


figure(6)
hold on
% plot( (Pt_Ring(N_Ring).Location(1:1:end,1)),(Pt_Ring(N_Ring).Location(1:1:end,2)))
% for i = 1 : size(kernel,2)
%     if (size(kernel{i},1) ~= 0)
%     
%         plot(kernel{i}(:,1), y_poly_kernel{i})
%         
%     end
% end

th = 0:pi/50:2*pi;

for i = 1 : size(pks,2)

    index_pks(i) = find(-Radius_poly_kernel == pks(i));
    index_radius = Radius_poly_kernel(index_pks(i));
    kernel_clust_2(i) = kernel(index_pks(i));
    scatter(kernel_clust_2{i}(:,1),kernel_clust_2{i}(:,2))
    xCenter(i) = xCenter(index_pks(i));
    yCenter(i) = yCenter(index_pks(i));

    xunit = index_radius * cos(th) + xCenter(i);
    yunit = index_radius * sin(th) + yCenter(i);
    plot(xunit, yunit);
end

xCenter = xCenter(index_pks);
yCenter = yCenter(index_pks);
scatter(xCenter,yCenter)
hold off

% figure(7)
% plot( (Pt_Ring(N_Ring).Location(1:1:end,1)),(Pt_Ring(N_Ring).Location(1:1:end,2)))
% hold on
% for i  = 1 : size(Radius_poly_kernel,2)
%     if(i == size(Radius_poly_kernel,2))
% 
%         if(cov(Radius_poly_kernel(i),Radius_poly_kernel(1)) >= mean(toto(:)))
%             kernel_clust{i} = kernel{i};
%             scatter(kernel_clust{i}(:,1), kernel_clust{i}(:,2))
%             
%         end
%     elseif(cov(Radius_poly_kernel(i:i+1)) >= mean(toto(:)))
%         
%         kernel_clust{i} = kernel{i};
%         scatter(kernel_clust{i}(:,1), kernel_clust{i}(:,2))
% 
%     end
% 
% end
% hold off
% 
% figure(8)
% h = histogram(toto);
% dataMean = mean(toto(:));
% dataMedian = median(toto(:));
% grid on;
% hold on;
% % Put up vertical lines there
% xline(dataMean, 'Color', 'r', 'LineWidth', 2);
% xline(dataMedian, 'Color', 'k', 'LineWidth', 2);

x = (Pt_Ring(N_Ring).Location(1:1:end,1));
y = (Pt_Ring(N_Ring).Location(1:1:end,2));
X = [x,y];
for i = 1 : size(x,1)

    point = [x(i),y(i) ; centroid(:,1),centroid(:,2)];
    dist(i) = pdist(point,'minkowski');

end

myfunc = @(X,K)(kmeans(X, K, 'emptyaction','singleton','replicate',10));
eva = evalclusters(X,myfunc,'silhouette','klist',[1:20]);




figure(7)
subplot(5,1,1)
plot(dist)
subplot(5,1,2)
dist_pks = findpeaks(dist, 'MinPeakProminence',1);
findpeaks(dist,'MinPeakProminence',1)
subplot(5,1,3)
plot(-dist)
subplot(5,1,4)
minus_dist_pks = findpeaks(-dist,'MinPeakProminence',1);
findpeaks(-dist,'MinPeakProminence',1)

for i = 1 : size(dist_pks,2)
    index_dist(i,:) = find(dist == dist_pks(i));
end

for i = 1 : size(minus_dist_pks,2)
    minus_index_dist(i,:) = find(-dist == minus_dist_pks(i));
end

dist_pks = [x(index_dist), y(index_dist)];
minus_dist_psk = [x(minus_index_dist), y(minus_index_dist)];

subplot(5,1,5)
plot(x,y)
hold on
scatter(centroid(:,1), centroid(:,2))
scatter(dist_pks(:,1), dist_pks(:,2))
scatter(minus_dist_psk(:,1), minus_dist_psk(:,2))
hold off

figure(8)
subplot(2,1,1)
plot(eva)
subplot(2,1,2)
gscatter(X(:,1),X(:,2),eva.OptimalY,'rbg','xod')
% 
% x = (Pt_Ring(N_Ring).Location(1:2:end,1));
% y = (Pt_Ring(N_Ring).Location(1:2:end,2));
% X = [x,y];

N = 2;
maxDistance = 1;
i = 1;
x_temp = x;
y_temp = y;
cluster = cell.empty;
watchdog = double.empty;
%RANSAC version 1
while(true)   
    watchdog(i+1) = size(x_temp,1);
%     disp(size(x_temp,1))
%     disp(watchdog(i))
%     if size(x_temp,1) <= 3
%         break;
%     end
    if watchdog(i) == size(x_temp,1) || size(x_temp,1) == 0
        break;
    end
    [P, inlierIdx] = fitPolynomialRANSAC([x_temp,y_temp],N,maxDistance);
    yRecoveredCurve = polyval(P,x_temp);
    cluster{i} = [x_temp(inlierIdx),y_temp(inlierIdx)];
    x_temp(inlierIdx) = [];
    y_temp(inlierIdx) = [];
    i = i+1;
end

figure(9)
hold on
for i = 1 : size(cluster,2)
    if(size(cluster{i}) ~= 0)
        scatter(cluster{i}(:,1), cluster{i}(:,2))
    end
end
% plot(x(inlierIdx),y(inlierIdx),'.',x(~inlierIdx),y(~inlierIdx),'ro')
% legend('Fit polynomial','Inlier points','Outlier points')
legend('Fit polynomial RANSAC version 1')
hold off

%RANSAC version 2
i = 1;
cluster = cell.empty;
watchdog = double.empty;
while(true)
    disp(size(X,1))
    watchdog(i+1) = size(X,1);
    if watchdog(i) == size(X,1) || size(X,1) <= 2
        break;
    end
    fitLineFcn = @(X) polyfit(X(:,1),X(:,2),1); % fit function using polyfit
    evalLineFcn = @(fitLineFcn, X) sum((X(:,2) - polyval(fitLineFcn, X(:,1))).^2,2);
    [modelRANSAC, inlierIdx] = ransac(X,fitLineFcn,evalLineFcn, N,maxDistance);
    RecoveredCurve = polyval(modelRANSAC,x);
    cluster{i} = [X(inlierIdx,1), X(inlierIdx,2)];
    X(inlierIdx,:) = [];
    i = i+1;
end
figure(10)
% plot(x,RecoveredCurve,'-g','LineWidth',3)
hold on
for i = 1 : size(cluster,2)
    scatter(cluster{i}(:,1), cluster{i}(:,2))
end
% plot(x(inlierIdx),y(inlierIdx),'.',x(~inlierIdx),y(~inlierIdx),'ro')
% legend('Fit polynomial','Inlier points','Outlier points')
legend('Fit polynomial RANSAC version 2')
hold off
% figure(2)
%     % pcshow(Pt_Ring(N_Ring), 'MarkerSize', 50)
%     cc = jet(Ring_mat(N_Ring).cluster_size_poly);
%     n_cluster = 7;
%     sgtitle(['Point cloud ring ', num2str(N_Ring), ' from figure ', num2str(N_model)], 'interpreter', 'latex');
%     subplot(2,2,1)
%     hold on
%     for i = 1 : Ring_mat(N_Ring).cluster_size_poly  
%         scatter3(Mat_cluster_poly{N_Ring,i}(:,1),Mat_cluster_poly{N_Ring,i}(:,2),Mat_cluster_poly{N_Ring,i}(:,3),'*', 'color', cc(i,:));
%     end
%     % plot(Pt_Ring(N_Ring).Location(1:50,1),Ring_mat(159).y1);
%     subtitle(['Global pointcloud'], 'interpreter', 'latex');
%     hold off
%     
%     subplot(2,2,2)
%     hold on
%     for i = 1 : Ring_mat(N_Ring).cluster_size_poly
%     %     scatter(Mat_cluster{N_Ring,i}(:,1),Mat_cluster{N_Ring,i}(:,2),'*')
%         
%         plot(Mat_cluster_poly{N_Ring,i}(:,1),Ring_mat(N_Ring).y_poly{i})
%         err{i} = (Mat_cluster_poly{N_Ring,i}(:,2))-Ring_mat(N_Ring).y_poly{i};
%         T{i} = table(Mat_cluster_poly{N_Ring,i}(:,1),Mat_cluster_poly{N_Ring,i}(:,2),Ring_mat(N_Ring).y_poly{i},err{i},'VariableNames',{'X','Y','Fit','FitError'});
%         Legend{i} = ['cluster ', num2str(i)];
%     end
%         legend(Legend)
%         subtitle(['Segmented point cloud with Polynomial Regression in 3rd degree'], 'interpreter', 'latex');
%     hold off
%     
%     h = subplot(2,2,3);
%     hPos = get(gca, 'Position');  
%     hPos(1,4) = hPos(1,4)/1.1;              % reduce the height by half
%     hPos(1,2) = hPos(1,2) + hPos(1,4)-0.30;
%     hPos(1,1) = hPos(1,1)*1.7;
%     hPos(1,3) = hPos(1,3) - 0.175;
%     subplot(2,2,3)
%     axis off
%     uitable('Data',T{n_cluster}{:,:},'ColumnName',T{n_cluster}.Properties.VariableNames,'RowName',T{n_cluster}.Properties.RowNames,'Units', 'Normalized', 'Position', hPos);
%     subtitle(['Table with X and Y parmeters and their fit error on the cluster ', num2str(n_cluster)], 'interpreter', 'latex');
% 
%     subplot(2,2,4)
%     hold on
%     scatter(Mat_cluster_poly{N_Ring,n_cluster}(:,1),Mat_cluster_poly{N_Ring,n_cluster}(:,2));
%     plot(Mat_cluster_poly{N_Ring,n_cluster}(:,1),Ring_mat(N_Ring).y_poly{n_cluster})
%     plot(Mat_cluster_poly{N_Ring,n_cluster}(:,1),Ring_mat(N_Ring).y_poly{n_cluster}+2*err{n_cluster},'m--',Mat_cluster_poly{N_Ring,n_cluster}(:,1),Ring_mat(N_Ring).y_poly{n_cluster}-2*err{n_cluster},'b--')
%     hold off
%     subtitle(['Polynomial regression curve of the cluster ', num2str(n_cluster), ' with error estimate interval'], 'interpreter', 'latex');
%     t.FontSize = 16;