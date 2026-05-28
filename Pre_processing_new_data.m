clear
close all
clc
% date = '14-10-2015';
% date2 = '14-Oct-2015';
% directory = dir('C:/Users/Kevin_S/Desktop/Scan_corrig/Données brutes/Scan Autun 01-10-2015\HK-44*_01-Oct-2015_ver1_points.mat');
directory = dir('/Users/kevin/DocumentsLocal/PCL/newF/*.ply');

dir_Ring = '/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/';
dir_Slice = '/Users/kevin/DocumentsLocal/PCL/Slice_aquisition_aligned/';
dir_Pcd = '/Users/kevin/DocumentsLocal/PCL/Pcd_aquisition_aligned/';

if (~isfolder(dir_Ring))
    mkdir ('/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/')
end
if ((~isfolder(dir_Slice)))
    mkdir ('/Users/kevin/DocumentsLocal/PCL/Slice_aquisition_aligned/')
end
if ((~isfolder(dir_Pcd)))
    mkdir ('/Users/kevin/DocumentsLocal/PCL/Pcd_aquisition_aligned/')
end

Layer = 100;
Thresh_Ring = 0.02; %The resolution of layers. Threshold == 0.05 at minima
Thresh_Slice = 6;
K = 5;%Number of neighborhoods
numClusters_curves = 5;

for i = 1 : size(directory,1)
    %Load brut points
    str_name = directory(i).name(1:strfind(directory(i).name,'.')-1);
    % tokens = regexp(str_name, '^(HK-\d+)?(Hk-\d+)?(_[a-zA-Z]+|-?[a-zA-Z]+)?', 'tokens');  % Capture 'HK-1000', suivi de lettres après un underscore ou un tiret
    % str_number = [tokens{1}{1}, tokens{1}{2:end}];  % Combiner 'HK-1000' avec les lettres, si elles existent

    if (~isfolder(['/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/' str_name]))
        mkdir (['/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/' str_name])
        % mkdir (['C:/Users/Secre/Desktop/Save_matlab_acquisition/Slice aquisition/' str_number)
    end
        % Data = load(['/Users/kevin/DocumentsLocal/PCL/' str_name '.ply']);
        Data = pcread(['/Users/kevin/DocumentsLocal/PCL/newF/' str_name '.ply']);
    
        % X = [Data.Xclean.', Data.Yclean.', Data.Zclean.'];
        X = Data.Location;
        X(:,3) = X(:,3) - min(X(:,3));
        Pt_Data = pointCloud(X);
    
        % pcwrite(Pt_Data,['/Users/kevin/DocumentsLocal/PCL/Pcd_aquisition/F' i '.pcd'])
        [Ring_X, Ring_Y, Ring_Z, Ring] = Layercut2(Pt_Data, Thresh_Ring);
        % [Slice_X, Slice_Y, Slice_Z] = slicecut(Data, Thresh_Slice);
        
        %Save the rings
        loop = 1;
        for j = 1 : size(Ring_Z,2)
            Ring = (cell2mat({Ring_X{1,j}'; Ring_Y{1,j}'; Ring_Z{1,j}'})).';
            if(~isempty(Ring))
                Pt_Ring = pointCloud(Ring);
                pcwrite(Pt_Ring,['/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/' str_name '/' str_name '_Ring_' num2str(loop) '.pcd'])
                loop = loop+1;
            end
                %         [labels,numClusters] = pcsegdist(Pt_Ring,1.2);
    %         [indices] = FindNearest_Angle(Pt_Ring);              %Searching for neighbors, angles and curvature
            
    %         [labels, numClusters, membership, members] = Clustering(Pt_Ring); %Clustering
    
    %         [H, angle_hough, offsets] = houghpoint(Pt_Ring.Location(:,(1:2)),[-pi/2,pi/2],[-max(hypot(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2))),max(hypot(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2)))],1);
    %         A = tan(angle_hough);
    %         B = offsets./cos(angle_hough);
    %         Y = A.*Pt_Ring.Location(:,1)+B;
    
    %         [K_curve, Radius, O, DetO, curvative, cluster_num, geometric_cluster, cluster_size, angle, Radius_poly, cluster_num_poly, cluster_poly, cluster_size_poly, y_poly, err] = convexity(Pt_Ring, indices);  
    
    %         [labels_curves] = Clustering_curves(DetO, numClusters_curves);
    
    %         save(['Ring aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(j) '.mat'], ...
    %             'labels','labels_curves','numClusters','numClusters_curves','members','DetO','K_curve', 'Radius','O', 'angle', 'indices', 'curvative');
    
    %         save(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(j) '.mat'], ...
    %             'labels',"labels_curves",'numClusters',"numClusters_curves",'members','DetO','K_curve', 'Radius','O', 'angle', 'indices', 'curvative', 'cluster_num', 'geometric_cluster', 'cluster_size', 'Radius_poly', 'cluster_num_poly', 'cluster_poly', 'cluster_size_poly', 'y_poly', 'err');
       
        end
% % %     for k = 1 : size(Slice_Z,2)
% % %         Slice = (cell2mat({Slice_X{1,k}; Slice_Y{1,k}; Slice_Z{1,k}})).';
% % %         Pt_Slice = pointCloud(Slice);
% % % %         [labels,numClusters] = pcsegdist(Pt_Slice,0.8);
% % %         pcwrite(Pt_Slice,['Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Slice_' num2str(k) '.pcd'])
% % %         [indices, angle] = FindNearest_AngleXZ(Pt_Slice);  
% % %         
% % %         [K_curve, Radius, O, DetO, curvative] = convexityXZ(Pt_Slice, indices);    
% % %        
% % %         save(['Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Slice_' num2str(k) '.mat'], ...
% % %             'labels','numClusters', 'K_curve', 'Radius','O', 'DetO', 'angle', 'indices', 'curvative');
% % % %         save(['Ring aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(j) '.mat'], 'K_curve', "Radius","O", "DetO", 'angle', "indices");
% % %     end
 
end

% colors = 'grb';
% 
% for k = 1:numClusters
%     toplot = labels == k;
%     p(k) = plot(Pt_Ring.Location(toplot,1), Pt_Ring.Location(toplot,2), ...
%                 'Color', colors(k), ...
%                 'Marker', 'o', ...
%                 'DisplayName', sprintf('Sector %d', k));
% end

