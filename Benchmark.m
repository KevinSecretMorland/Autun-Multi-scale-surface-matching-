function [out_patch] =  Benchmark(directory_GT, directory_frags, GT, threshold,synth)
% directory = dir('C:/Users/Secre/Desktop/Save_matlab_acquisition/Ring aquisition/HK-*');
% dir_GT = dir('C:/Users/Secre/Desktop/plot code/GT/*.csv');
% model = {dir_GT.name}';

% for i = 1 : length(model)
%     [~, model{i,:}, ~] = fileparts(model{i});
%     % Séparer la chaîne en utilisant le caractère underscore '_'
%     parts = strsplit(model{i,:}, '_');
%     if (length(parts) < 3)
%         parts = strsplit(model{i,:}, '-');
%         part1 = parts{1};
%         parts = strsplit(parts{2}, '_');
%         part2 = parts{1};
%         part3 = parts{2};
%         N_model{i,1} = [part1 '-' part2];% 120-a
%         N_model{i,2} = [part1 '-' part3]; % 120-b
%     else
%         % Extraire les parties après le premier et le second underscore
%         part1 = parts{1};
%         part2 = parts{2}; % Après le premier underscore
%         part3 = parts{3}; % Après le second underscore
%         N_model{i,1} = [part1 '_' part2];% 120_a
%         N_model{i,2} = [part1 '_' part3]; % 120_b
%     end
%     % Concaténer avec '120'
% 
% end

% N_model = [{N_model{1,1}}';{N_model{1,2}}';{N_model{2,1}}';{N_model{2,2}}';{N_model{9,1}}';{N_model{9,2}}];
% [Pt_Ring, Ring, n_Ring] = load_pcd(directory, N_model);
% 
% resolution = 40;
% num_rings = 3;
% threshold = 31;
% out_patch = cell.empty;
% learning = false;

% dir_GT = dir('C:/Users/Secre/Desktop/plot code/GT/*.csv');
% model = {dir_GT.name}';

disp('Loading dataset..')


    
if(GT)
    model = {directory_GT.name}';
    N_model = cell(length(model),2);
    for i = 1 : length(model)
        [~, model{i,:}, ~] = fileparts(model{i});
        % Séparer la chaîne en utilisant le caractère underscore '_'
        parts = strsplit(model{i,:}, '_');
        if (length(parts) < 3)
            parts = strsplit(model{i,:}, '-');
            part1 = parts{1};
            parts = strsplit(parts{2}, '_');
            part2 = parts{1};
            part3 = parts{2};
            N_model{i,1} = [part1 '-' part2];% 120-a
            N_model{i,2} = [part1 '-' part3]; % 120-b
        else
            % Extraire les parties après le premier et le second underscore
            part1 = parts{1};
            part2 = parts{2}; % Après le premier underscore
            part3 = parts{3}; % Après le second underscore
            N_model{i,1} = [part1 '_' part2];% 120_a
            N_model{i,2} = [part1 '_' part3]; % 120_b
        end
        % Concaténer avec '120'

    end
    N_model = unique(N_model(:));
    % N_model = N_model([1,2,3,4,14,17],:);
    N_model = N_model([14,17,21,22,23,24,26,27],:);
else
    model = {directory_frags(1:6).name}';
    N_model = model;
end

[Pt_Ring, ~, ~] = load_pcd(directory_frags, N_model, GT);

% [fig1_pc,fig2_pc,f1,f2] = create_synth_2(50,1,400);
% N_model = [{'fig1'};{'fig2'}];
% Pt_Ring = [{fig1_pc},{fig2_pc}];

resolution = 20;
num_rings = 10;
out_patch = [];
learning = false;
addnoise = true;
amp_noise = 0.001;

disp('Dataset loaded !')

for parent = 1 : length(N_model)
    for child = 1 : length(N_model)      
        if parent ~= child
            disp(['HK_' N_model{parent} '& HK_' N_model{child}])
            if(length(Pt_Ring{parent}) >= length(Pt_Ring{child}))
                parent_ring = round(length(Pt_Ring{parent})/2);
                z_temp = zeros(1,length(Pt_Ring{child}));
                for i = 1 : length(Pt_Ring{child})
                    z_temp(i) = abs(mean(Pt_Ring{child}(i).Location(:,3)) - mean(Pt_Ring{parent}(parent_ring).Location(:,3)));
                end
                [~,child_ring] = min(z_temp);
            else
                child_ring = round(length(Pt_Ring{child})/2);
                z_temp = zeros(1,length(Pt_Ring{parent}));
                for i = 1 : length(Pt_Ring{parent})
                    z_temp(i) = abs(mean(Pt_Ring{parent}(i).Location(:,3)) - mean(Pt_Ring{child}(child_ring).Location(:,3)));
                end
                [~,parent_ring] = min(z_temp);
            end

            % poly = polyshape(Pt_Ring{parent}(parent_ring).Location(:,1:2),'Simplify',false);
            % main_area_parent = perimeter(poly);
            % 
            % poly = polyshape(Pt_Ring{child}(child_ring).Location(:,1:2),'Simplify',false);
            % main_area_child = perimeter(poly);
            % 
            % mean_gap_parent = mean_gap(Pt_Ring{parent}(parent_ring).Location(:,1:2));
            % mean_gap_child = mean_gap(Pt_Ring{child}(child_ring).Location(:,1:2));
            % 
            % [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(Pt_Ring{parent}, parent_ring, num_rings, resolution, true, main_area_parent, threshold);
            % [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(Pt_Ring{child}, child_ring, num_rings, resolution, false, main_area_child, threshold);
            % 
            % [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring), Pt_Ring{child}(child_ring), Pics, [], learning, parent, child, GT);   
            % out_patch = [out_patch;dist_patch];
        
        if(synth)

            f1 = cell(1,num_rings*2+1);
            f2 = cell(1,num_rings*2+1);
            for i  = 1 : num_rings*2+1
        
                f1{i} = Pt_Ring{parent}((parent_ring-num_rings)+i).Location;
                f2{i} = Pt_Ring{child}((child_ring-num_rings)+i).Location;
        
                if(addnoise)
                    f1{i} = add_noise(f1{i},amp_noise);
                    f2{i} = add_noise(f2{i},amp_noise);
                end
        
            end
    
            poly1 = polyshape(f1{3}(:,1:2),'Simplify',false);
            main_area_parent = perimeter(poly1);
        
            poly2 = polyshape(f1{3}(:,1:2),'Simplify',false);
            main_area_child = perimeter(poly2);
            
            mean_gap_parent = mean_gap(f1{3}(:,1:2));
            mean_gap_child = mean_gap(f1{3}(:,1:2));

            [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(f1, parent_ring, num_rings, resolution, true, main_area_parent, threshold,synth);
            [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(f2, child_ring, num_rings, resolution, false, main_area_child, threshold,synth);
        
            [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, resolution_parent, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, f1, f2, Pics, [], learning, parent, child, synth);   
            out_patch = [out_patch;dist_patch];

        else
            
            poly1 = polyshape(Pt_Ring{parent}(parent_ring).Location(:,1:2),'Simplify',false);
            main_area_parent = perimeter(poly1);
        
            poly2 = polyshape(Pt_Ring{child}(child_ring).Location(:,1:2),'Simplify',false);
            main_area_child = perimeter(poly2);
            
            mean_gap_parent = mean_gap(Pt_Ring{parent}(parent_ring).Location(:,1:2));
            mean_gap_child = mean_gap(Pt_Ring{child}(child_ring).Location(:,1:2));
        
            [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(Pt_Ring{parent}, parent_ring, num_rings, resolution, true, main_area_parent, threshold,synth);
            [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(Pt_Ring{child}, child_ring, num_rings, resolution, false, main_area_child, threshold,synth);
        
            [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, resolution_parent, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring-num_rings : parent_ring+num_rings), Pt_Ring{child}(child_ring-num_rings : child_ring+num_rings), Pics, [], learning, parent, child, synth);   
            out_patch = [out_patch;dist_patch];
        end

        

        end
    end
end

% csvwrite('out_benchmark_bench.csv', out_patch);