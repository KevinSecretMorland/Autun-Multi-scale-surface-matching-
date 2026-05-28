clear
close all

N_model = 441;
N_Slice = 50;

red = cell.empty;
green = cell.empty;
blue = cell.empty;

Data_Slice = pointCloud.empty;

a = dir(['C:/Users/Kevin_S/Desktop/plot code/Slice aquisition/HK-' num2str(N_model) '_01-Oct-2015_ver1_points\Slice_*']);
n = numel(a);

Data = load(['C:/Users/Kevin_S/Desktop/Scan_corrig/Données brutes/Scan Autun 01-10-2015/HK-' num2str(N_model) '_01-Oct-2015_ver1_points']);
New_Data = [Data.X3.', Data.Y3.', Data.Z3.'];
Pt_Data = pointCloud(New_Data);

Slice_mat = struct('labels',[],'numClusters',[],'DetO',[],'K_curve',[],'O',{},'Radius',[],'angle',[],'indices',[],'curvative',[]);

for i = 1 : n

    Data_Slice(i) = pcread(['Slice aquisition\HK-' num2str(N_model) '_01-Oct-2015_ver1_points\Slice_' num2str(i) '.pcd']);
    Slice_mat(i) = load(['Slice aquisition/HK-' num2str(N_model) '_01-Oct-2015_ver1_points/Data_Slice_' num2str(i) '.mat']);

end

tf = ispolycw(Data_Slice(1).Location(:,1),Data_Slice(1).Location(:,2)); %Check if clockwise

for l = 1 : size(Data_Slice,2)
    for k = 1 : size(Slice_mat(l).K_curve,2)
        if(Slice_mat(l).curvative(k) == 1)
    %         Data_Ring.Location(indices(:,k),1),Data_Ring.Location(indices(:,k),2),Data_Ring.Location(indices(:,k),3);
            red{l}(:,k) = [Data_Slice(l).Location(Slice_mat(l).indices(1,k),1); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),2); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),3)];
           
        elseif(Slice_mat(l).curvative(k) == -1)       
            green{l}(:,k)= [Data_Slice(l).Location(Slice_mat(l).indices(1,k),1); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),2); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),3)];
        elseif(Slice_mat(l).curvative(k) == 0)  
            blue{l}(:,k)= [Data_Slice(l).Location(Slice_mat(l).indices(1,k),1); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),2); ...
            Data_Slice(l).Location(Slice_mat(l).indices(1,k),3)];
        end
    end
end
red = cell2mat(red);
green = cell2mat(green);
blue = cell2mat(blue);
%Plot pointcloud Ring + neightbors
figure
pcshow(Data_Slice(N_Slice), 'MarkerSize', 50)
hold on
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
    
plot3(red(1,:),red(2,:),red(3,:),'*r')
plot3(green(1,:),green(2,:),green(3,:),'*g')
plot3(blue(1,:),blue(2,:),blue(3,:),'*b')

legend('Point Cloud','Query Point','Nearest Neighbors','Location','southoutside','Color',[1 1 1])
hold off

figure
[labels,numClusters] = pcsegdist(Pt_Data,0.8);
pcshow(Pt_Data.Location,labels)
colormap(hsv(numClusters))
title('Point Cloud Clusters')

