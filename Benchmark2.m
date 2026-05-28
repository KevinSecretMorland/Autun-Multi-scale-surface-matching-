function [out_patch] =  Benchmark2

%directory = dir('/home/secret/Documents/test_workstation/Save_matlab_acquisition/Ring aquisition/HK-*');
directory = dir ('/Users/kevin/DocumentsLocal/PCL/Ring_aquisition/new*');
dir_GT = dir('/Users/kevin/DocumentsLocal/PCL/GT/*.xlsx');
model = {dir_GT.name}';


disp('Loading dataset..')

Schema = [{1,2};{1,4};{2,3};{3,2}];
frag = [{1};{2};{3};{4}];
    
[Pt_Ring,~,~] = load_pcd(directory, frag, true);

resolution = 20;
num_rings = 0;
out_patch = [];
learning = false;
addnoise = false;
amp_noise = 0.001;
synth = false;
threshold = 310000;

disp('Dataset loaded !')

for parent = 1 : length(Schema)
    for child = 1 : length(Schema)      
        if parent ~= child

             disp(['NewF' int2str(parent) ' & NewF' int2str(child)])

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
            
            parent_ring = length(Pt_Ring{parent})-1000;
            child_ring = length(Pt_Ring{child})-1000;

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
out_patch = array2table(out_patch,"VariableNames",["p","c","ErrorK","errorK","ErrorL","inf","ErrorN","errorN","CorrN2","ErrorP","errorP","parent","child","SP_resolution"]);
writetable(out_patch,'New_out_benchmark_bench.csv');