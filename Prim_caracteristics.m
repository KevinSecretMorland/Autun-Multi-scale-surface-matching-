function[K_curve, Radius, Orientation_mat, detO, curvative, cluster_num, cluster, cluster_size, angle] = Prim_caracteristics(indices, Data_Ring)

K_curve = double.empty;
Radius = double.empty;
angle = double.empty;
Orientation_mat = double.empty;
detO = double.empty;
curvative = double.empty;
k = 1;
l = 1;
temp = double.empty;
cluster_num = double.empty;
cluster = cell.empty;

for i  = 1 : size(indices,2)
        if (size(Data_Ring.Location(indices),2) >= 3)

            xA = Data_Ring.Location(indices(1,l),1);
            yA = Data_Ring.Location(indices(1,l),2);
            zA = Data_Ring.Location(indices(1,l),3);
            
            xC = Data_Ring.Location(indices(3,i),1);
            yC = Data_Ring.Location(indices(3,i),2);
            zC = Data_Ring.Location(indices(3,i),3);
            
            xB = Data_Ring.Location(indices(2,i),1);
            yB = Data_Ring.Location(indices(2,i),2);
            zB = Data_Ring.Location(indices(2,i),3);

            P0 = [xB,yB,zA];
            P1 = [xC,yC,zB];
            P2 = [xA,yA,zC];

            n1 = (P2 - P0) / norm(P2 - P0);%Normalized vectors
            n2 = (P1 - P0) / norm(P1 - P0);
            
            angle(i) = (atan2(norm(cross(n1, n2)), dot(n1, n2)))*180./pi;
            %         S = sqrt((x2-x1)^2+(y2-y1)^2);
            %         Radius(i) = S./alpha;
            
            a = sqrt((xA-xB)^2+(yA-yB)^2); % The three sides
            b = sqrt((xB-xC)^2+(yB-yC)^2);
            c = sqrt((xC-xA)^2+(yC-yA)^2);
            s = (a+b+c)/2;
            A = sqrt(s*(s-a)*(s-b)*(s-c)); % Area of triangle
            K_curve(i) = 4*A/(a*b*c); % Curvature of circumscribing circle
            Radius(k) = 1./K_curve(i); %Curvature = 1/ Radius and inverse. Curvature of 0.1 = Radius of 10.
            
            temp(i) = i;
            
            if(angle(i) <= 130)
                l = i;
                
                temp = nonzeros(temp);
                cluster_num{k} = Data_Ring.Location(temp,1:2);
%                 cluster_num{k} = unique(cluster_num{k});
                k = k+1;
                temp = double.empty;

            end

            %Determination of local curve orientation.
            Orientation_mat{i} = [1, xA, yA;1, xB, yB; 1, xC, yC];
            detO(i) = xB*yC - xC*yB - xA*yC + xA*yB + yA*xC - yA*xB;
            %        detO(i) = (xB-xA).*(yC-yA) - (xC-xA).*(yB- yA); %Method Laplace expansion
            
            if(detO(i) < 0)
                curvative(i) = 1;       
            elseif(detO(i) > 0)       
                curvative(i) = -1;
            elseif(detO(i) == 0)  
                curvative(i) = 0;
            end
        %Counter counterclockwise so :
        %if det0 < 0 => concave else convex
        end
        
        

end
if (isempty(temp) == 0)
    temp = nonzeros(temp);
    cluster_num{k} = Data_Ring.Location(temp,1:2);
%         cluster_num{k} = unique(cluster_num{k});
end
cluster_size = size(cluster_num,2);
for i = 1 : size(cluster_num,2)
    for j = 1 : size(cluster_num{i},1)
        [~, cluster{i}] = find(cluster_num{i}(:,1));
    end
    cluster{i} = cluster{i}*i;
end
cluster = vertcat(cluster{:});
