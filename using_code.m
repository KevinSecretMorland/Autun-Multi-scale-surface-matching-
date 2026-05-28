clear
close all
clc

% directory = dir('C:/Users/Secre/Desktop/Save_matlab_acquisition/Ring aquisition/HK-*');
% N_model = [{'545_d'};{'545_gh'};];
% [Pt_Ring, Ring, n_Ring] = load_pcd(directory, N_model);

[fig1_pc,fig2_pc,f1,f2, GT_1] = create_synth_2(50,1,400);
[fig3_pc,fig4_pc,f3,f4, GT_2] = create_synth_2(50,0.6,400);
[fig5_pc,fig6_pc,f5,f6, GT_3] = create_synth_2(50,2,400);
N_model = [{'fig1'};{'fig2'};{'fig3'};{'fig4'};{'fig5'};{'fig6'}];
Pt_Ring = [{fig1_pc},{fig2_pc},{fig3_pc},{fig4_pc},{fig5_pc},{fig6_pc}];

resolution = 40;
num_rings = 3;
threshold = 31;
out_patch = cell.empty;
learning = false;

for parent = 1 : length(N_model)
    for child = 1 : length(N_model)
        z_temp = double.empty;
        if parent ~= child
            
            if(length(Pt_Ring{parent}) >= length(Pt_Ring{child}))
                parent_ring = round(length(Pt_Ring{parent})/2);
                for i = 1 : length(Pt_Ring{child})
                    z_temp(i) = abs(mean(Pt_Ring{child}(i).Location(:,3)) - mean(Pt_Ring{parent}(parent_ring).Location(:,3)));
                end
                [~,child_ring] = min(z_temp);
            else
                child_ring = round(length(Pt_Ring{child})/2);
                for i = 1 : length(Pt_Ring{parent})
                    z_temp(i) = abs(mean(Pt_Ring{parent}(i).Location(:,3)) - mean(Pt_Ring{child}(child_ring).Location(:,3)));
                end
                [~,parent_ring] = min(z_temp);
            end

            poly = polyshape(Pt_Ring{parent}(parent_ring).Location(:,1:2),'Simplify',false);
            main_area_parent = perimeter(poly);
    
            poly = polyshape(Pt_Ring{child}(child_ring).Location(:,1:2),'Simplify',false);
            main_area_child = perimeter(poly);
            
            mean_gap_parent = mean_gap(Pt_Ring{parent}(parent_ring).Location(:,1:2));
            mean_gap_child = mean_gap(Pt_Ring{child}(child_ring).Location(:,1:2));

            [Patch_parent, ~, ~, Idx_patch_parent, circle_fit_parent, ka_parent, resolution_parent] = make_patchs(Pt_Ring{parent}, parent_ring, num_rings, resolution, true, main_area_parent, threshold);
            [Patch_child, Normales, Pics, Idx_patch_child, circle_fit_child, ka_child, resolution_child] = make_patchs(Pt_Ring{child}, child_ring, num_rings, resolution, false, main_area_child, threshold);

            [dist_patch] = corr_patch_2(Patch_parent, ka_parent, Patch_child, ka_child, Idx_patch_child, mean_gap_parent, mean_gap_child, Normales, Pt_Ring{parent}(parent_ring), Pt_Ring{child}(child_ring), Pics, [], learning, parent, child);   
            out_patch = [out_patch,{dist_patch}];

        
        end
    end
end
