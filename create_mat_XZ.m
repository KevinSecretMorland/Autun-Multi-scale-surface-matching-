clear
close all

a = dir('C:/Users/Kevin_S/Desktop/Scan_corrig/Données brutes/Scan Autun 01-10-2015\HK-44*_01-Oct-2015_ver1_points.mat');
n = numel(a);
Layer = 100;
Thresh = 6; %The resolution of layers. Threshold == 0.05 at minima
K = 3;%Number of neighborhoods

for i = 1 : n
    %Load brut points
    mkdir (['C:/Users/Kevin_S/Desktop/plot code/Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points'])
    Data = load(['C:/Users/Kevin_S/Desktop/Scan_corrig/Données brutes/Scan Autun 01-10-2015/HK-44' num2str(i) '_01-Oct-2015_ver1_points']);
    [Slice_X, Slice_Y, Slice_Z, X, Y, Z] = slicecut(Data, Thresh);
    
    %Save the rings
%     for j = 1 : size(Slice_Z,2)
    for j = 1 : size(Slice_Z,2)
         Slice = (cell2mat({Slice_X{1,j}; Slice_Y{1,j}; Slice_Z{1,j}})).';
         Pt_Slice = pointCloud(Slice);
         pcwrite(Pt_Slice,['Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Slice_' num2str(j) '.pcd'])

        %Searching for neighbors, angles and curvature
        [indices, angle, P1, P2, P3, ax, ay, az] = FindNearest_AngleXZ(Pt_Slice);    
        [K_curve, Radius, O, DetO, curvative] = convexityXZ(Pt_Slice, indices);    
        save(['Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Slice_' num2str(j) '.mat'], 'K_curve', 'Radius','O', 'DetO', 'angle', 'indices', 'curvative');
    end

end

% [~, idx_min] = min(Ring_X{1,1});
% minimum = Ring_X{1,1}(idx_min);
% 
% mini = sqrt(abs(minimum-Ring_Z{1,1}).^2);
% [~, idx_mini] = min(mini);


% Disp = 15; %Position of Neighbors points
% %Plot pointcloud Ring + neightbors
% figure
% pcshow(Data_Ring, 'MarkerSize', 50)
% hold on
% % plot3(point(Disp,1),point(Disp,2),point(Disp,3),'*r')
% % plot3(centroid(1),centroid(2),point(Disp,3),'*g')
% for k = 1 : size(indices,2)
%     if (DetO(k) < 0)
%         plot3(Data_Ring.Location(indices(:,k),1),Data_Ring.Location(indices(:,k),2),Data_Ring.Location(indices(:,k),3),'g*')
%     elseif (DetO(k) > 0)
%         plot3(Data_Ring.Location(indices(:,k),1),Data_Ring.Location(indices(:,k),2),Data_Ring.Location(indices(:,k),3),'r*')
%     end
% end
% % plot3(Data_Ring.Location(indices(:,Disp),1),Data_Ring.Location(indices(:,Disp),2),Data_Ring.Location(indices(:,Disp),3),'b*')
% legend('Point Cloud','Query Point','Nearest Neighbors','Location','southoutside','Color',[1 1 1])
% hold off

% Plot entire figure
% figure
% scatter3(Slice(:,1),Slice(:,2),Slice(:,3),'.');
% % set(gca,'XLim',[min(X(:)) max(X(:))],'YLim',[min(Y(:)) max(Y(:))],'ZLim',[min(Z(:)), max(Z(:))])
% xlabel('X');
% ylabel('Y');
% zlabel('Z');

%plot Ring
% figure
% scatter3(Ring_X{1,Layer},Ring_Y{1,Layer},Ring_Z{1,Layer},'.');
% set(gca,'XLim',[min(X(:)) max(X(:))],'YLim',[min(Y(:)) max(Y(:))],'ZLim',[min(Z(:)), max(Z(:))])
% xlabel('X');
% ylabel('Y');
% zlabel('Z');
