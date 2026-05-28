function GT_match

%directory = dir('/home/secret/Documents/test_workstation/Save_matlab_acquisition/Ring aquisition/HK-*');
directory = dir ('/Users/kevin/DocumentsLocal/PCL/Ring_aquisition/new*');
dir_GT = dir('/home/secret/Documents/test_workstation/plot code/GT/*.csv');
model = {dir_GT.name}';
model = {model{[8,12,13,15]}}';


disp('Loading dataset..')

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

N_model = [{N_model{:,1}}';{N_model{:,2}}'];

[Pt_Ring,~,~] = load_pcd(directory, N_model, true);

% [fig1_pc,fig2_pc,f1,f2] = create_synth_2(50,1,400);
% N_model = [{'fig1'};{'fig2'}];
% Pt_Ring = [{fig1_pc},{fig2_pc}];

resolution = 20;
num_rings = 1;
% threshold = 310;
threshold = 310;
out_patch = [];
learning = true;
synth = false;
disp('Dataset loaded !')

for couple = 1 : length(model)
% for couple = 1 : 1

    parent = couple;
    child = couple + length(model);     

    disp(['HK_' N_model{couple} ' & HK_' N_model{couple + length(model)}])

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

    poly1 = polyshape(Pt_Ring{parent}(parent_ring).Location(:,1:2),'Simplify',false);
    main_area_parent = perimeter(poly1);

    poly2 = polyshape(Pt_Ring{child}(child_ring).Location(:,1:2),'Simplify',false);
    main_area_child = perimeter(poly2);
    
    mean_gap_parent = mean_gap(Pt_Ring{parent}(parent_ring).Location(:,1:2));
    mean_gap_child = mean_gap(Pt_Ring{child}(child_ring).Location(:,1:2));

    [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(Pt_Ring{parent}, parent_ring, num_rings, resolution, true, main_area_parent, threshold,synth);
    [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(Pt_Ring{child}, child_ring, num_rings, resolution, false, main_area_child, threshold,synth);

    [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, resolution_parent, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring-num_rings : parent_ring+num_rings), Pt_Ring{child}(child_ring-num_rings : child_ring+num_rings), Pics, model{couple}, learning, parent, child, synth);   
    out_patch = [out_patch;dist_patch];

end

out_patch = array2table(out_patch,"VariableNames",["p","c","ErrorK","errorK","ErrorL","inf","ErrorN","errorN","CorrN2","ErrorP","errorP","class","parent","child","SP_resolution"]);
writetable(out_patch,'out_GT_10_1_6_m.csv');
