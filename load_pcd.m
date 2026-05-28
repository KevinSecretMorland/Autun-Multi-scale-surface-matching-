function[Pt_Ring, Ring, n_Ring,title] = load_pcd(directory, N_model,GT)

    Pt_Ring = cell(1,length(directory));
    n_Ring = [];
        
    if(~GT)
        for i = 1 : size(N_model,1)

            % Ring = dir(['C:/Users/Secre/Desktop/Save_matlab_acquisition/Ring aquisition/HK-' num2str(N_model{i}) '/HK-' num2str(N_model{i}) '_Ring_*']);
            % Ring = dir(['/home/secret/Documents/test_workstation/plot code/fig_synth/' num2str(N_model{i}) '/' num2str(N_model{i}) '_ring/' num2str(N_model{i}) '_*']); %synth
            Ring = dir([directory(i).folder '/' num2str(N_model{i}) '/fig*']); %synth
            n_Ring = numel(Ring);
            for j = 1 : n_Ring
                % Pt_Ring{i}(j) = pcread(['C:/Users/Secre/Desktop/Save_matlab_acquisition/Ring aquisition/HK-' num2str(N_model{i}) '/HK-' num2str(N_model{i}) '_Ring_' num2str(j) '.pcd']);
                % Pt_Ring{i}(j) = pcread(['/home/secret/Documents/test_workstation/plot code/fig_synth/' num2str(N_model{i}) '/' num2str(N_model{i}) '_ring/' num2str(N_model{i}) '_' num2str(j) '_synth.pcd']);%synth
                Pt_Ring{i}(j) = pcread([directory(i).folder '/' num2str(N_model{i}) '/' num2str(N_model{i}) '_' num2str(j) '_synth.pcd']);%synth

            end
        end
    else
        % for i = 1 : size(directory,1)
            for j = 1 : size(N_model,1)
                Ring = dir(['/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/newF' num2str(N_model{j}) '/newF' num2str(N_model{j}) '_Ring_*']);%True pieces
                % Ring = dir(['/home/secret/Documents/test_workstation/Save_matlab_acquisition/Ring aquisition/HK-' num2str(N_model{j}) '/HK-' num2str(N_model{j}) '_Ring_*']);%True pieces
                Ring = natsortfiles({Ring.name});
                n_Ring = numel(Ring);
                title{j} = Ring;
                for k = 1 : n_Ring
                    Pt_Ring{j}(k) = pcread(['/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/newF' num2str(N_model{j}) '/' Ring{k}]);%True pieces
                    % Pt_Ring{j}(k) = pcread(['/home/secret/Documents/test_workstation/Save_matlab_acquisition/Ring aquisition/HK-' num2str(N_model{j}) '/HK-' num2str(N_model{j}) '_Ring_' num2str(k) '.pcd']);%True pieces
                    
                end
            end
        % end
    end
end