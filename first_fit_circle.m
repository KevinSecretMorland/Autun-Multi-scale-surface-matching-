function[circle_fit_pts,idx_pt, gap_cat, Area] = first_fit_circle(Pt_Ring)

    gap_cat = [];
    circle_fit_pts = {};
%     [k,~] = convhull(Pt_Ring(:,1:2));
    poly = polyshape(Pt_Ring(:,1:2),'Simplify',false);
    Area = perimeter(poly);
    idx_pt = Pt_Ring(:,1:2);
    fig_gap = mean_gap(idx_pt);
    gap_cat = [gap_cat;fig_gap];
%     disp(['Mean gap: ' num2str(fig_gap)]);
    
    for reference_point = 1 : length(Pt_Ring)
        max_points = 2;
        pt_coord = [];
        Pratt = [];
        Q = inf;
        cv = [];
        cv(1) = 0;
        num = [];
%         Alpha = 1;
%         centroid = [0,0];
        
        while(true)       
%             if (Q < Alpha || cv > 0.001 || (reference_point + (max_points)) > length(Pt_Ring))
            max_points = max_points + 1;
            if (cv(end) > 0.001 || (reference_point + (max_points)) > length(Pt_Ring))
                if(length(cv) == 2)
                    Pratt = Pratt(end,:);
                    num = num(end);
                    cv = cv(end);
                    pt_coord = pt_coord{end};
                elseif(length(cv) > 2)
                    Pratt = Pratt(end-1,:);
                    num = num(end-1);
                    cv = cv(end-1);
                    pt_coord = pt_coord{end-1};
                else
                    break;
                end
                break;
            end
            pt = reference_point+(0:max_points);
            pt_coord = [pt_coord,{unique(Pt_Ring(pt,1:2),'rows')}];
            % pt_coord = unique(pt_coord(:,1:2),'rows');
            % max_points = size(pt_coord,1);
            Pratt = [Pratt;CircleFitByPratt(pt_coord{end}(:,1:2))]; %Radius dans centers of fit circle
            rk = pdist2(pt_coord{end},[Pratt(end,1), Pratt(end,2)]);
            num = [num,sqrt(mean((rk-Pratt(end,3)).^2))];
            % r_pts = sqrt(((Pt_Ring(reference_point+(0:max_points),1))-Pratt(1)).^2+((Pt_Ring(reference_point+(0:max_points),2))-Pratt(2)).^2); %Radius of points
%             rmse = sqrt(var(r_pts-Pratt(3))); %Fitting error
            % cv = [cv,abs(std(pt_coord{end})/mean(pt_coord{end}))]; %Calculus of Coeficient of variation. The more the value of the coeficient is high, the more the dispertion around the mean is high, so the more the error is high.
            cv = [cv,sqrt(mean((rk-Pratt(end,3)).^2))/mean(rk)];
            if(isnan(Pratt(end,3)) || isinf(Pratt(end,3)))
                Pratt(end,:) = [1,1,1];
            end
            % if (round(mean(r_pts) - Pratt(3),6) == 0)
            %     LambdaX = zeros(length(pt_coord),1);
            % else
            %     LambdaX = (r_pts-Pratt(3))./abs(r_pts-Pratt(3)); %Instability of points around the circle
            % end
            % 
            % Q = std(LambdaX); %Quality of instability with standard deviation;

        end

        if(~isempty(pt_coord))
            [normals,~] = normalvector(pt_coord);
            [~,tangente] = normalvector(pt_coord);
            [hauteur] = find_pics(pt_coord(:,1:2), poly);
            
%             d1 = pdist2(([Pratt(1),Pratt(2)]), centroid);
%             d2 = pdist2(median(pt_coord(:,1:2)),centroid);
%             Phi = 1 + (d2./d1); %]1 ; C(x,y)[
%             Gamma = ([Pratt(1), Pratt(2)]) - median(pt_coord(:,1:2));
%             Omega = ([Pratt(1), Pratt(2)]) - (Gamma./Phi);
%             in = inpolygon(Omega(:,1), Omega(:,2), Pt_Ring(:,1), Pt_Ring(:,2));
% 
%             if(in == 0)
%                 in = -1;
%             end


            % toto = mean(pt_coord(:,1:2))+normals'/2;
            % if(isinterior(poly, toto(1),toto(2)) == 1)
            %     normals = -normals;
            %     tangente = -tangente;
            % end

            % normals = invert_normals(normals',{pt_coord(:,1:2)});

%             vec_mean_center = Pratt(1:2)-mean(pt_coord(:,1:2));
            
            
            
            radial_vec = -(mean(pt_coord(:,1:2)) - Pratt(1:2));
            if dot(normals, radial_vec) > 0
                normals = -normals; % Inverser si l'orientation est incorrecte
            end

            in = isinterior(poly,mean(pt_coord(:,1))+radial_vec(1)*(1/Pratt(3)*0.1),mean(pt_coord(:,2))+radial_vec(2)*(1/Pratt(3)*0.1)) * 2 - 1;
            
            psnr = 10 * log10(Pratt(end,3)^2 / num(end));

            circle_fit_pts{reference_point,1} = Pt_Ring(pt,:); %Points fitted
            circle_fit_pts{reference_point,2} = Pratt; %Circle fitting
            circle_fit_pts{reference_point,3} = Q; %Quality of instability with standard deviation;
            circle_fit_pts{reference_point,4} = cv; %Fitting error
            circle_fit_pts{reference_point,5} = in; %Convex or concave
%             circle_fit_pts{reference_point,6} = Figure(pt(1:end-2),1:2);
%             circle_fit_pts{reference_point,6} = [];
            circle_fit_pts{reference_point,7} = [normals];
            circle_fit_pts{reference_point,8} = (1./Pratt(3))*in;
            % circle_fit_pts{reference_point,9} = LambdaX;
            circle_fit_pts{reference_point,10} = hauteur;
            circle_fit_pts{reference_point,11} = num;

            % circle_fit_pts{reference_point,10} = mean_gap(Pt_Ring(pt,:), true, true); %Mean gap from local points
            % circle_fit_pts{reference_point,11} = mean_gap(Pt_Ring(pt,:), true, true)/fig_gap; %Ratio between global gap and local gap

        end       
    end
    
end