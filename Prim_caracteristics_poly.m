function[Radius_poly, cluster_num_poly, cluster_poly, cluster_size_poly, y_poly, err] = Prim_caracteristics_poly(Data_Ring, Radius)

cluster_poly = cell.empty;
%     cluster_size = double.empty;
cluster_num_poly = cell.empty;
Radius_poly = double.empty;
y_poly = cell.empty;
err = cell.empty;

k = 1;
l = 1;
temp = double.empty;
% for i = 1 : size(Data_Ring,2) %Curve polynomial radius
    MeanRad = mean(Radius);
    for j = 1 : size(Data_Ring.Location(:,1))
        degree = 3;
        temp(j) = j;
        numPoints = numel(Data_Ring.Location(l:j,1));          
        %Calculus of Radius from polynomial
        [p,S] = polyfit(Data_Ring.Location(l:j,1),Data_Ring.Location(l:j,2),degree); %Calculus of Polynomial Regression
        y_poly{k} = polyval(p,Data_Ring.Location(l:j,1),S);
        err{k} = Data_Ring.Location(l:j,2) - y_poly{k};

        if(abs(mean(err{k})) < 1)  
            degree = degree+1;
            [p,S] = polyfit(Data_Ring.Location(l:j,1),Data_Ring.Location(l:j,2),degree); %Calculus of Polynomial Regression with better degree
            y_poly{k} = polyval(p,Data_Ring.Location(l:j,1),S);
            err{k} = Data_Ring.Location(l:j,2) - y_poly{k};
        end

        xx = Data_Ring.Location(l:j,1) .* Data_Ring.Location(l:j,1);
        yy = y_poly{k} .* y_poly{k};
        xy = Data_Ring.Location(l:j,1) .* y_poly{k};
        A = [sum(Data_Ring.Location(l:j,1)),  sum(y_poly{k}),  numPoints;
             sum(xy), sum(yy), sum(y_poly{k});
             sum(xx), sum(xy), sum(Data_Ring.Location(l:j,1))];
        B = [-sum(xx + yy) ;
             -sum(xx .* y_poly{k} + yy .* y_poly{k});
             -sum(xx .* Data_Ring.Location(l:j,1) + xy .* y_poly{k})];
        a = A \ B;
%                 xCenter = -.5 * a(1);
%                 yCenter = -.5 * a(2);
        Radius_poly(k)  =  [sqrt((a(1) ^ 2 + a(2) ^ 2) / 4 - a(3))];
        if (j-l >= 4)
            if ((Radius_poly(k) > MeanRad*0.5) && (Radius_poly(k) < (MeanRad+MeanRad*2)))
                
                temp = nonzeros(temp);
                cluster_num_poly{k} = Data_Ring.Location(temp);
                MeanRad = Radius_poly(k);
%                     T(k) = table(Data_Ring(i).Location(l:j,1),Data_Ring(i).Location(l:j,2),y1,Data_Ring(i).Location(l:j,2)-y1,'VariableNames',{'X','Y','Fit','FitError'});
%                     max_radius = mean(nonzeros(Radius_poly(j)));
                l = j+1;
                temp = double.empty;
                k = k+1;
            end

        end
%             
    end
% end

if (isempty(temp) == 0)
%         k = k+1;
    temp = nonzeros(temp); 
    cluster_num_poly{k} = Data_Ring.Location(temp);
%         cluster_num{k} = unique(cluster_num{k});
end
cluster_size_poly = size(cluster_num_poly,2);
%     size(cluster_num_poly,2)
for i = 1 : size(cluster_num_poly,2)
    for j = 1 : size(cluster_num_poly{i},1)
        [~, cluster_poly{i}] = find(cluster_num_poly{i});
    end
    cluster_poly{i} = cluster_poly{i}*i;
end
cluster_poly = vertcat(cluster_poly{:});
