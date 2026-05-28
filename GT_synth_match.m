function[out_patch] = GT_synth_match(directory_frags,Create,threshold)

% directory = dir('C:/Users/Secre/Desktop/Save_matlab_acquisition/Ring aquisition/HK-*');
% dir_GT = dir('C:/Users/Secre/Desktop/plot code/GT/*.csv');
% model = {dir_GT.name}';
Dir = '/Users/kevin/Documents/plot code/';
if(Create == true)
    n_couches = 50;
    rayon = 1;
    n_points = 250;
    disp('Create synth dataset..')
    
    [fig1_pc,fig2_pc,~,~, GT_1] = create_synth_2(n_couches,rayon,n_points);
    [fig3_pc,fig4_pc,~,~, GT_2] = create_synth_2(n_couches,rayon,n_points);
    [fig5_pc,fig6_pc,~,~, GT_3] = create_synth_2(n_couches,rayon,n_points);
    model = [{'fig1'};{'fig2'};{'fig3'};{'fig4'};{'fig5'};{'fig6'}];
    Pt_Ring = [{fig1_pc},{fig2_pc},{fig3_pc},{fig4_pc},{fig5_pc},{fig6_pc}];
    % GT = [{GT_1(5:end,:)}, {GT_2(5:end,:)}, {GT_3(5:end,:)}];
    GT = [{GT_1}, {GT_2}, {GT_3}];

    disp('Synth loaded !')
        
    n_dir = 6;
    
    if (~isfolder(Dir))
        mkdir ('/Users/kevin/Documents/plot code/fig_synth_2/')
        mkdir ('/Users/kevin/Documents/plot code/GT_synth_2/')
        for i = 1 : n_dir
        mkdir (['/Users/kevin/Documents/plot code/fig_synth_2/fig_' int2str(i) '/'])
        % mkdir (['C:/Users/Secre/Desktop/plot code/fig_synth/fig_' int2str(i) '/fig_' int2str(i) '_ring/'])
        end    
    end
    
    for i = 1 : n_dir/2
        writematrix(GT{i},['GT_synth_2/GT_fig_' int2str(i) '_synth.csv']);
    end

    for i = 1 : length(fig1_pc)
        pcwrite(fig1_pc(i),[Dir 'fig_synth_2/fig_1/fig_1_' int2str(i) '_synth.pcd'])
        pcwrite(fig2_pc(i),[Dir 'fig_synth_2/fig_2/fig_2_' int2str(i) '_synth.pcd'])
        pcwrite(fig3_pc(i),[Dir 'fig_synth_2/fig_3/fig_3_' int2str(i) '_synth.pcd'])
        pcwrite(fig4_pc(i),[Dir 'fig_synth_2/fig_4/fig_4_' int2str(i) '_synth.pcd'])
        pcwrite(fig5_pc(i),[Dir 'fig_synth_2/fig_5/fig_5_' int2str(i) '_synth.pcd'])
        pcwrite(fig6_pc(i),[Dir 'fig_synth_2/fig_6/fig_6_' int2str(i) '_synth.pcd'])
    end
    
    disp('Synth Saved !')
else
    model = {directory_frags(1:6).name}';
    N_model = model;
    [Pt_Ring, ~, ~] = load_pcd(directory_frags, N_model, false);
    GT = cell(1,length(N_model));
    for i = 1 : length(N_model)/2      
        GT{i} = load([Dir 'GT_synth_2/GT_fig_' num2str(i) '_synth.csv']);
    end
end

resolution = 20;
num_rings = 10;
% threshold = 31;
out_patch = [];
learning = true;
synth = true;
addnoise = true;
amp_noise = 0.001;
k = 0;

for couple = 1 : 2 : length(model)
% for couple = 5 : 6

    k = k+1;
    % k = 3;
    parent = couple;
    child = couple + 1;     
    
    disp([model{parent} ' & ' model{child}])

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
    
    f1 = cell(1,num_rings*2+1);
    f2 = cell(1,num_rings*2+1);
    f1_before = cell(1,num_rings*2+1);
    f2_before = cell(1,num_rings*2+1);

    for i  = 1 : num_rings*2+1

        f1{i} = Pt_Ring{parent}((parent_ring-num_rings)+i).Location;
        f2{i} = Pt_Ring{child}((child_ring-num_rings)+i).Location;
        f1_before{i} = f1{i};
        f2_before{i} = f2{i};

        if(addnoise)
            f1{i} = add_noise(f1{i},amp_noise);
            f2{i} = add_noise(f2{i},amp_noise);
        end

    end

    poly = polyshape(f1{3}(:,1:2),'Simplify',false);
    main_area_parent = perimeter(poly);

    poly = polyshape(f2{3}(:,1:2),'Simplify',false);
    main_area_child = perimeter(poly);
    
    mean_gap_parent = mean_gap(f1{3}(:,1:2));
    mean_gap_child = mean_gap(f2{3}(:,1:2));

    [Patch_parent, ~, ~, ~, circ_fit_p, ka_parent, resolution_parent] = make_patchs(f1, parent_ring, num_rings, resolution, true, main_area_parent, threshold,synth);
    [Patch_child, Normales, Pics, Idx_patch_child, circ_fit_c, ka_child, ~] = make_patchs(f2, child_ring, num_rings, resolution, false, main_area_child, threshold,synth);
    cv_cat = [];
    for i = 1 : length(circ_fit_c)
        cv_cat = [cv_cat;vertcat(circ_fit_c{1,i}{:,11})];
    end
    cv_cat = mean(cv_cat);

    % GT{k}(:,1) = GT{k}(:,1) - (resolution_parent + 3 - 1); %Correction de la GT en prenant en compte la résolution des patchs ainsi que la perte de la dernière triplette de points.
    % GT{k} = GT{k}(1:end-(resolution_parent+3-1),:); %Correction de la GT en prenant en compte la résolution des patchs ainsi que la perte de la dernière triplette de points.
    % GT{k}(:,2) = flip(GT{k}(:,2) - (resolution_parent+3-1)); %Correction de la GT en prenant en compte la résolution des patchs ainsi que la perte de la dernière triplette de points.
    GT{k} = [GT{k}(1:length(GT{k})-(resolution_parent+3-1),1),flip((length(Patch_child)-(resolution_parent-2))-flip(GT{k}(resolution_parent+3:end,2)))];
    
    if(Create)
        writematrix(GT{k},['GT_synth_2/GT_fig_' int2str(k) '_ajusted_synth.csv']);
    end
    
    % [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring-num_rings : parent_ring+num_rings), Pt_Ring{child}(child_ring-num_rings : child_ring+num_rings), Pics, GT{k}, learning, parent, child, synth);   
    [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, resolution, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, f1, f2, Pics, GT{k}, learning, parent, child, synth);   
    out_patch = [out_patch;dist_patch];
end

out_patch = array2table(out_patch,"VariableNames",["p","c","ErrorK","errorK","ErrorL","inf","ErrorN","errorN","CorrN2","ErrorP","errorP","class","parent","child","SP_resolution"]);

