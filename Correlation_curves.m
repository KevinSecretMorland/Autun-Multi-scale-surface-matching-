clear
close all
clc
% N_model = 9;
N = 100;


Pt_Slice = pointCloud.empty;
Pt_Ring = pointCloud.empty;
Pt_cluster = double.empty;
n_Ring = double.empty;
ssr = cell.empty;
snd = cell.empty;
Max_cluster = cell.empty;
idx = cell.empty;
Max_Ring = cell.empty;
Mat_cluster = cell.empty;

model = dir('C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Slice aquisition/HK-44*_01-Oct-2015_ver1_points');
n_model = numel(model);

% Pt_Data = pcread(['C:\Users\Kevin_S\Desktop\plot code\Pcd aquisition\HK-44' num2str(N_model) '_01-Oct-2015_ver1_points\Pcd_Data_' num2str(N_model) '.pcd']);

Ring_mat = struct('labels',[],'labels_curves',[],'numClusters',[],'numClusters_curves',[],'members',[],'DetO',[],'K_curve',[],'Radius',[],'O',{},'angle',[],'indices',[],'curvative',[],'cluster_num',{}, 'geometric_cluster',[], 'cluster_size', []);
Slice_mat = struct('labels',[],'numClusters',[],'K_curve',[],'Radius',[],'O',{},'DetO',[],'angle',[],'indices',[],'curvative',[]);

for i = 1 : n_model

    slice = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points\Slice_*']);
    n_Slice = numel(slice);

    ring = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points\Ring_*']);
    n_Ring = numel(ring);

    for j = 1 : n_Ring
    
%         Pt_Ring(j) = pcread(['Ring aquisition\HK-44' num2str(i) '_01-Oct-2015_ver1_points\Ring_' num2str(j) '.pcd']);
        Ring_mat(i,j) = load(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Ring_' num2str(j) '.mat']);

    end
    
    for j = 1 : n_Slice
    
%         Pt_Slice(j) = pcread(['Slice aquisition\HK-44' num2str(i) '_01-Oct-2015_ver1_points\Slice_' num2str(j) '.pcd']);
        Slice_mat(i,j) = load(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Slice aquisition/HK-44' num2str(i) '_01-Oct-2015_ver1_points/Data_Slice_' num2str(j) '.mat']);
    
    end
end

for daughter = 1 : n_model
    ring = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(daughter) '_01-Oct-2015_ver1_points\Ring_*']);
    n_Ring = numel(ring);
    for i = 1 : n_Ring
%         for j = 1 : Ring_mat(daughter,i).numClusters_curves
%         cluster = find(Ring_mat(daughter,i).labels_curves == j);
        for j = 1 : Ring_mat(daughter,i).cluster_size
            cluster = find(Ring_mat(daughter,i).geometric_cluster == j);
            Mat_cluster{daughter}{i,j}= Ring_mat(daughter,i).DetO(cluster);
        end
    end
end

%  convn(Pt_cluster{1}{4,1},Pt_cluster{2}{4,2}(end:-1:1,end:-1:1,end:-1:1))
%  Cross correlation with convolution
%  correlation needs taking the complex conjugate of one of the operands

% find where the small pointcloud fits in the larger point cloud.
% Subtract the mean value so that there are roughly equal numbers of negative and positive values.




for mother = 1 : n_model

    ring_fig1 = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(mother) '_01-Oct-2015_ver1_points\Ring_*']);
    n_Ring_fig1 = numel(ring_fig1);
    for daughter = 1 : n_model
        
        ring_fig2 = dir(['C:/Users/Kevin_S/Desktop/Save_matlab_acquisition/Ring aquisition/HK-44' num2str(daughter) '_01-Oct-2015_ver1_points\Ring_*']);       
        n_Ring_fig2 = numel(ring_fig2);
    
        if n_Ring_fig1 <= n_Ring_fig2
            n_Ring = n_Ring_fig1;
        else
            n_Ring = n_Ring_fig2;
        end

        if (daughter~=mother)

            if(size(daughter,2) < size(mother,2))
                data_size = size(daughter,2);
            else
                data_size = size(mother,2);
            end  

            for i = 1 : n_Ring
                for j = 1 : data_size
                    if (isempty(Mat_cluster{mother}{i,j}) == 0 && isempty(Mat_cluster{daughter}{i,j}) == 0)
%                         crr = xcorr2(Mat_cluster{mother}{i,1},-(Mat_cluster{daughter}{i,j}));
                        crr = convn(Mat_cluster{mother}{i,1},Mat_cluster{daughter}{i,j}(end:-1:1,end:-1:1,end:-1:1));
                        [ssr{mother}{daughter}(i,j),snd{mother}{daughter}(i,j)] = max(crr(:)); % estimatation location of the lower-right corner of the section
        %                 [ij{h}(i,j),ji{h}(i,j)] = ind2sub(size(crr),snd{h}(i,j)); %convert the one-dimensional location of the maximum to two-dimensional coordinates
                    else 
                        ssr{mother}{daughter}(i,j) = 0;
                        snd{mother}{daughter}(i,j) = 0;
                    end              
                end

                B = ssr{mother}{daughter}(i,:);
                B(B == 0) = NaN;
                [Max_cluster{mother}(daughter,i), idx{mother}(daughter,i)] = max(B);
        
        %         C = Max_cluster(:,i);
        %         C(C == 0) = NaN;
        %         maximum = max(C);
        %         C(C ~= maximum) = NaN;
        %         Max_Ring(:,:) = C; 
        
            end
        end
    %     else
    %         ssr{h} = [];
    %     end
    end
end

for j = 1 : size(Max_cluster,2)
    for i = 1 : size(Max_cluster{j},2)
        C = Max_cluster{j}(:,i);
        C(C == 0) = NaN;
        maximum = max(C);
        C(C ~= maximum) = NaN;
        Max_Ring{j}(:,i) = C;
    end
end

for i = 1 : size(Max_Ring,2)
    M(i) = max(Max_Ring{1,i}, [], 'all');
    [corr_fig(i),corr_ring(i)] =  find(Max_Ring{1,i} == M(i));
    [toto(i),corr_clust(i)] = find(ssr{1,i}{1,corr_fig(i)} == M(i));
end

corr = vertcat(corr_fig,corr_ring,corr_clust);

% for i = 1 : n_model
%     occurance(i,:) = nnz(~isnan(Max_Ring(i,:)));
% 
% end

% crr = xcorr2(Pt_cluster{1}{86,1}(:,[1,2]),Pt_cluster{2}{86,1}(:,[1,2]));
% [ssr,snd] = max(crr(:)); % estimatation location of the lower-right corner of the section
% [ij,ji] = ind2sub(size(crr),snd); %convert the one-dimensional location of the maximum to two-dimensional coordinates
% figure
% plot(crr(:))
% title('Cross-Correlation')
% hold on
% plot(snd,ssr,'or')
% hold off
% text(snd*1.05,ssr,'Maximum')