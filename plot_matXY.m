clear
close all

N_model = 441;
N_Ring = 50;
Disp = 5; %Position of Neighbors points

a = dir(['C:/Users/Kevin_S/Desktop/plot code/Ring aquisition/HK-' num2str(N_model) '_01-Oct-2015_ver1_points\Ring_*']);
n = numel(a);

Data_Ring = pointCloud.empty;
Ring_mat = struct('DetO',[],'K_curve',[],'O',{},'Radius',[],'angle',[],'indices',[]);
red = cell.empty;
green = cell.empty;
blue = cell.empty;

for i = 1 : n

    Data_Ring(i) = pcread(['Ring aquisition\HK-' num2str(N_model) '_01-Oct-2015_ver1_points\Ring_' num2str(i) '.pcd']);
    Ring_mat(i) = load(['Ring aquisition/HK-' num2str(N_model) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(i) '.mat']);

end

tf = ispolycw(Data_Ring(1).Location(:,1),Data_Ring(1).Location(:,2)); %Check if clockwise

for l = 1 : size(Data_Ring,2)
    for k = 1 : size(Ring_mat(l).K_curve,2)
        if(Ring_mat(l).DetO(k) < 0)
    %         Data_Ring.Location(indices(:,k),1),Data_Ring.Location(indices(:,k),2),Data_Ring.Location(indices(:,k),3);
            red{l}(:,k) = [Data_Ring(l).Location(Ring_mat(l).indices(1,k),1); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),2); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),3)];
           
        elseif(Ring_mat(l).DetO(k) > 0)       
            green{l}(:,k)= [Data_Ring(l).Location(Ring_mat(l).indices(1,k),1); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),2); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),3)];
        elseif(Ring_mat(l).DetO(k) == 0)  
            blue{l}(:,k)= [Data_Ring(l).Location(Ring_mat(l).indices(1,k),1); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),2); ...
            Data_Ring(l).Location(Ring_mat(l).indices(1,k),3)];
        end
    end
end
red = cell2mat(red);
green = cell2mat(green);
blue = cell2mat(blue);
%Plot pointcloud Ring + neightbors
figure
pcshow(Data_Ring(N_Ring), 'MarkerSize', 50)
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

