function[labels] = Clustering_curves(DetO, numClusters)
% 
% % n_model = numel(model);
% % labels_curves = double.empty;
% % cluster = double.empty(0,5);
% % for h = 1 : n_model
% %     ring = dir(['C:/Users/Kevin_S/Desktop/plot code/Ring aquisition/HK-44' num2str(h) '_01-Oct-2015_ver1_points\Ring_*']);
% %     n_Ring = numel(ring);
% %     for i = 1 : n_Ring
% %     temp = 1;
% %     n_clust = 1;
% %      for j = 1 : size(Ring_mat(h,i).DetO,2)
% %     for j = 1 : size(DetO,2)
% %         labels_curves(j) = n_clust;
% %         temp = temp + 1;
% %         if(temp > numClusters)
% %             n_clust = n_clust+1;
% %             temp = 1;
% %         end           
% %         
% %      end
% % end

while (mod(size(DetO,2),numClusters) ~= 0)
   DetO(end+1) = 0;
end
mat_curves = reshape(DetO,[],numClusters);
[~,labels] = find(mat_curves); 


