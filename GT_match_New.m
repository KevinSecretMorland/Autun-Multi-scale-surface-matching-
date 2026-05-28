function GT_match_New

%directory = dir('/home/secret/Documents/test_workstation/Save_matlab_acquisition/Ring aquisition/HK-*');
directory = dir ('/Users/kevin/DocumentsLocal/PCL/Ring_aquisition_aligned/new*');
dir_GT = dir('/Users/kevin/DocumentsLocal/PCL/GT/*.xlsx');
model = {dir_GT.name}';



disp('Loading dataset..')

for i = 2 : length(model)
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

Schema = [{1,2};{1,4};{2,3};{2,4}];
frag = [{1};{2};{3};{4}];


% N_model = [{N_model{:,1}}';{N_model{:,2}}'];

[Pt_Ring,~,~,title] = load_pcd(directory, frag, true);

% [fig1_pc,fig2_pc,f1,f2] = create_synth_2(50,1,400);
% N_model = [{'fig1'};{'fig2'}];
% Pt_Ring = [{fig1_pc},{fig2_pc}];

resolution = 50;
num_rings = 0;
% threshold = 310;
threshold = 310000;
out_patch = [];
learning = true;
synth = false;
disp('Dataset loaded !')

for couple = 1 : length(Schema)
% for couple = 1 : 1

    parent = Schema{couple,1};
    child = Schema{couple,2};     

    disp(['NewF' int2str(parent) ' & NewF' int2str(child)])

    if(length(Pt_Ring{parent}) >= length(Pt_Ring{child}))
        disp('source > cible')
        % parent_ring = round(length(Pt_Ring{parent})/2);
        parent_ring = length(Pt_Ring{parent})-1000;
        z_temp = zeros(1,length(Pt_Ring{child}));
        for i = 1 : length(Pt_Ring{child})
            z_temp(i) = abs(mean(Pt_Ring{child}(i).ZLimits) - mean(Pt_Ring{parent}(parent_ring).ZLimits));
        end
        [~,child_ring] = min(z_temp);
    else
        disp('cible > source')
        % child_ring = round(length(Pt_Ring{child})/2);
        child_ring = length(Pt_Ring{child})-1000;
        z_temp = zeros(1,length(Pt_Ring{parent}));
        for i = 1 : length(Pt_Ring{parent})
            z_temp(i) = abs(mean(Pt_Ring{parent}(i).Location(:,3)) - mean(Pt_Ring{child}(child_ring).Location(:,3)));
        end
        [~,parent_ring] = min(z_temp);
    end
    
    parent_ring = length(Pt_Ring{parent})-1000;
    child_ring = length(Pt_Ring{child})-1000;

    poly1 = polyshape(Pt_Ring{parent}(parent_ring).Location(:,1:2),'Simplify',false);
    main_area_parent = perimeter(poly1);

    poly2 = polyshape(Pt_Ring{child}(child_ring).Location(:,1:2),'Simplify',false);
    main_area_child = perimeter(poly2);
    
    mean_gap_parent = mean_gap(Pt_Ring{parent}(parent_ring).Location(:,1:2));
    mean_gap_child = mean_gap(Pt_Ring{child}(child_ring).Location(:,1:2));

    disp(title{parent}(parent_ring))
    disp(title{child}(child_ring))

    [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(Pt_Ring{parent}, parent_ring, num_rings, resolution, true, main_area_parent, threshold,synth);
    [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(Pt_Ring{child}, child_ring, num_rings, resolution, false, main_area_child, threshold,synth);

    [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, resolution_parent, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring-num_rings : parent_ring+num_rings), Pt_Ring{child}(child_ring-num_rings : child_ring+num_rings), Pics, model{couple}, learning, parent, child, synth);   
    out_patch = [out_patch;dist_patch];

end

out_patch = array2table(out_patch,"VariableNames",["p","c","ErrorK","errorK","ErrorL","inf","ErrorN","errorN","CorrN2","ErrorP","errorP","class","parent","child","SP_resolution"]);
writetable(out_patch,'New_out_GT_20_1_6_m_basse_resolution.csv');
disp('done !')