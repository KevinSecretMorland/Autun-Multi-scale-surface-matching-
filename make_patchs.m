function[Patch, Normales, Pics, Idx_patch, circle_fit, ka, resolution] = make_patchs(Figure, actual_ring,num_rings, resolution, parent, ret_Area, threshold, synth)

% Données réelles
    Patch = [];
    Normales = [];
    Pics = [];
    k = 1;
    rings = actual_ring-num_rings:actual_ring+num_rings;
    idx_ref = [];
    

    for z = 1 : length(rings)
        actual_ring = rings(z);
        if(parent == false)
            if(synth)
                fig = flip(Figure{z},1);
                % fig = flip(Figure(actual_ring).Location,1);

            else
                fig = flip(Figure(actual_ring).Location,1);  
                fig = reorderPointCloud2D(fig(:,1:2));
                if(rotationSense(fig) == 0)
                    fig = [fig(1,:);flip(fig(2:end,:))];
                end
            end
        else
            if(synth)
                fig = Figure{z};
                % fig = Figure(actual_ring).Location;
            else               
                fig = Figure(actual_ring).Location;
                fig = reorderPointCloud2D(fig(:,1:2));
                if(rotationSense(fig) == 1)
                    fig = [fig(1,:);flip(fig(2:end,:))];
                end
            end
        end

        if(z == 1)
            idx_ref = [fig(1,1), fig(1,2), fig(1,3)];
        else
            search_ref = knnsearch(fig,idx_ref)-1;
            fig = circshift(fig,-search_ref);
        end

        [circle_fit{z},ka{z},~,Area] = first_fit_circle(fig);
    end

    % Area = mean(Area);
    a = cell2mat(cellfun(@size,circle_fit,'uni',false)');
    % maxa = min([a{:}]);
    maxa = min(a(:,1));
    curve = [];
    idx_curve = {};
    % idx_result = [];
    normals = [];
    pics = [];
    % V = [];

    resolution = round((ret_Area*resolution)/threshold);

    for i = 1 : length(circle_fit)
        % b = ones(1,maxa-length(circle_fit{i})).*nan;
        % c = ones(3,maxa-length(circle_fit{i})).*nan;
        % b = ones(1,maxa-length(circle_fit{i})).*nan;
        % c = ones(3,maxa-length(circle_fit{i})).*nan;
        % d = cellfun(@(V) reshape(c, [], 3), num2cell(c,1), 'uniform', 0);
        % result_curve = reshape([[circle_fit{i}{:,8}] , b],1,[]); %Normalize data
        result_curve = [circle_fit{i}{:,8}];
        result_curve = result_curve(1:maxa);
        % b = ones(2,maxa-length(circle_fit{i})).*nan;
        % result_normals = reshape([[circle_fit{i}{:,7}] , b],2,[]); %Normalize data
        result_normals = [circle_fit{i}{:,7}];
        result_normals = result_normals(:,1:maxa);
        % idx_result = reshape({circle_fit{i}{:,1} , d{:}},1,[]);
        idx_result = circle_fit{i}(:,1)';
        idx_result = idx_result(1:maxa);
        % c = ones(1,maxa-length(circle_fit{i})).*nan;
        % d = cellfun(@(V) reshape(c, 1, []), num2cell(c,1), 'uniform', 0);
        % result_pics = reshape({circle_fit{i}{:,10} , d{:}},1,[]);
        result_pics = circle_fit{i}(:,10)';
        result_pics = result_pics(1:maxa);
        curve = [curve;result_curve];
        idx_curve = [idx_curve;idx_result];
        normals = [normals;result_normals];
        pics = [pics; result_pics];
    end

    if(parent == false)
        Patch = curve;
        Normales = normals;
        Idx_patch = idx_curve;
        Pics = pics;
    else
        Idx_patch = [];
        for i = 1: length(curve) - resolution
            if (i + resolution <= length(curve))
%                 Patch{1,k} = reshape((toto(:,i:i+resolution-1)),1,[]);
                Patch{1,k} = curve(:,i:i+resolution-1);
                Patch{2,k} = idx_curve(:,i:i+resolution-1);
                Patch{3,k} = i;
                Patch{4,k} = normals(:,i:i+resolution-1);
                Patch{5,k} = pics(:,i:i+resolution-1);
                
                k = k+1;
            end
        end
    end
end 