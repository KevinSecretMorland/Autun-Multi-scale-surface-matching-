function[detO, curvative, alpha, prim_direction, Circle_Pratt] = curvatures(Data_Ring, dim)
% function[K_curve, Radius_1, Orientation_mat_t, detO, curvative, alpha, prim_direction, rho, theta, rho_theta_d, rho_theta, d1, d2, dim, Radius_2, Roughness] = curvatures(Data_Ring, dim)

%bool_centroid is false when we don't need to know the stability of the rho
%alpha with centroid in the middle.

curve = cell.empty;
% K_curve = double.empty;
% Radius_1 = double.empty;
alpha = double.empty;
% Orientation_mat = double.empty;
detO = double.empty;
curvative = double.empty;
% rho = double.empty;
Circle_Pratt = double.empty;
Roughness = double.empty;
prim_direction = double.empty;
% d1 = double.empty;
% d2 = double.empty;
theta = double.empty;

centroid = [0,0,0];

for i = 1 : size(Data_Ring,1)
    if (i+dim >= size(Data_Ring,1))
        curve{i} = Data_Ring(i:1:size(Data_Ring,1),:);
        break;
    end
    curve{i} = Data_Ring(i:1:i+dim,:);
end

for i  = 1 : size(curve,2)
        if (size(curve{i},1) >= 3)
            if (dim <= 2) %Coordinates for only dim 3
                %Point A of curvature
                
                xA = curve{i}(1,1);
                yA = curve{i}(1,2);
                zA = curve{i}(1,3);
                
                %Point C
                xC = curve{i}(end,1);
                yC = curve{i}(end,2);
                zC = curve{i}(end,3);
                
                %Point B
                xB = curve{i}(round(size(curve{i},2)/2),1);
                yB = curve{i}(round(size(curve{i},2)/2),2);
                zB = curve{i}(round(size(curve{i},2)/2),3);
                Roughness(i,:) = 0;
                
            else %Coordinates for dimension > 3 / Multidimension

                p = polyfit(curve{i}(:,1),curve{i}(:,2),2); %Fit avec polynome d'ordre 2
                y = polyval(p,curve{i}(:,1));
                XY = [curve{i}(:,1),y];
                
                % Point A du polynome
                xA = XY(1,1);
                yA = XY(1,2);
                zA = curve{i}(1,3);
                
                %Point B du polynome
                xB = XY(round(size(XY,1)/2),1);
                yB = XY(round(size(XY,1)/2),2);
                zB = curve{i}(round(size(curve{i},2)/2),3);
                
                %Point C du polynome
                xC = XY(end,1);
                yC = XY(end,2);
                zC = curve{i}(end,3);

                
                %Distance between points from pointcloud and their polynome
                %equivalent
                Dr = (sqrt(sum((curve{i}(:,1:2) - XY(:,1:2)).^2,2)));
                %Calculus of roughness of each polynome
                Roughness(i,:) = mean(Dr);
            end
            
            %Centroid coordinates, centre de la primitive
            xB_c = centroid(1); 
            yB_c = centroid(2);
            zB_c = centroid(3);

            P0 = [xB,yB,zA];
            P1 = [xC,yC,zB];
            P2 = [xA,yA,zC];

            %direction of each primitives
            %mid is the median between point A and C
            mid = [(xA+xC)/2 , (yA+yC)/2];
            a = ([xB,yB]-centroid(1:2));
            b = ([xB,yB]-mid);  
            %Search for the angle of a-centroid-b
            prim_direction(i,:) = (atan2(det([a;b]),dot(a,b))); 

            %Calculus of rho and alpha with the centroid
            P0_c = [xB_c,yB_c,zA];
            P1_c = [xC,yC,zB_c];
            P2_c = [xA,yA,zC];
            
            n1 = (P2 - P0) / norm(P2 - P0);%Normalized vectors
            n2 = (P1 - P0) / norm(P1 - P0);
            
            n1_c = (P2_c - P0_c) / norm(P2_c - P0_c);%Normalized vectors
            n2_c = (P1_c - P0_c) / norm(P1_c - P0_c);

            %Distance between center of primitive and the centroid of the
            %figure
%             rho(i,:) = (sqrt(sum(([xB,yB,zB] - [0,0,0]).^2,2)))';
            %d1 is the distance between point B and A of primitive
%             d1(i,:) = (sqrt(sum(([xB,yB,zB] - [xA,yA,zA]).^2,2)))';
            %d2 is the distance between point B and A of primitive
%             d2(i,:) = (sqrt(sum(([xB,yB,zB] - [xC,yC,zC]).^2,2)))';
            
            %Calculus of angle of primitive
            alpha(i,:) = (atan2(norm(cross(n1, n2)), dot(n1, n2)));

            %Angle of primitive with centroid to evaluate the curve
            theta(i,:) = (atan2(norm(cross(n1_c, n2_c)), dot(n1_c, n2_c))); 

            %Avoid any NaN alpha of theta
            if (isnan(alpha(i,:)))
                alpha(i,:) = inf;
            end
            
            if (isnan(theta(i,:)))
                theta(i,:) = theta(i-1);
            end
            %         S = sqrt((x2-x1)^2+(y2-y1)^2);
            %         Radius(i) = S./alpha;
            
%             a = sqrt((xA-xB)^2+(yA-yB)^2); % The three sides
%             b = sqrt((xB-xC)^2+(yB-yC)^2);
%             c = sqrt((xC-xA)^2+(yC-yA)^2);
%             s = (a+b+c)/2;
%             A = sqrt(s*(s-a)*(s-b)*(s-c)); % Area of triangle
%             K_curve(i,:) = 4*A/(a*b*c); % Curvature of circumscribing circle
%             Radius_1(i,:) = 1./K_curve(i,:); %Curvature = 1/ Radius and inverse. Curvature of 0.1 = Radius of 10.
                   
%             mAB = (yB-yA)/(xB-xA);
%             mBC = (yC-yB)/(xC-xB); 
%             
%             if (mAB == mBC)
%                 Radius_2(i,:) = [];
%             else
% 
%                 P1x = xA;
%                 P1y = yA;
%     
%                 if(mAB ~= 0) 
%                     P2x = xB;
%                     P2y = yB;
%                     P3x = xC;
%                     P3y = yC;
%                     m = -1/mAB;
%                 elseif(mAB == 0)            
%                     P2x = xC;
%                     P2y = yC;
%                     P3x = xB;
%                     P3y = yB;
%                     mAC = (yC-yA)/(xC-xA);
%                     m = -1/mAC;
%                 end
%     
%                 midx = (P1x+P2x)/2;
%                 midy = (P1y+P2y)/2;
%                 b = midy-(m*midx);
%     
%                 Dx = (P3x^2+P3y^2-P1x^2-P1y^2+2*b*(P1y-P3y))/(2*(P3x-P1x+m*(P3y-P1y)));
%                 Dy = m*Dx+b;
%                 D = [Dx,Dy];
%                 Radius_2(i,:) = (sqrt(sum((D - [xA,yA]).^2,2)))';
%             end

            %Determination of local curve orientation. Method Laplace
            %expansion (cofactor expansion)
%             Orientation_mat{i} = [1, xA, yA;1, xB, yB; 1, xC, yC];
%             detO(i,:) = xB*yC - xC*yB - xA*yC + xA*yB + yA*xC - yA*xB;
            detO(i,:) = (xB-xC).*(yA-yC) - (xA-xC).*(yB- yC); 
            %Here the polygons are positively oriented (Counterclockwise)
            if(detO(i,:) < 0)
                curvative(i,:) = -1; %Concave
            elseif(detO(i,:) > 0)       
                curvative(i,:) = 1; %Convex
            elseif(detO(i,:) == 0)  
                curvative(i,:) = 0; %Collinear
            end
            
            x = [xA;xB;xC];
            y = [yA;yB;yC];

            if (xA ~= xB || xA ~= xC || xB ~= xC)
                Circle_Pratt(i,:) = CircleFitByPratt([x,y]);
            else
                Circle_Pratt(i,:) = Nan;
            end
        end
    
%         rho_theta = rho.*theta;
%         Orientation_mat_t = Orientation_mat.';
%         rho_theta_d = rho_theta./2;
end