clear
clc
close all

dir = 'C:\Users\k-secret\Desktop\plot code\Pcd aquisition\Scan Autun 14-10-2015\';
model = 'HK-545_gh_pcd_data.pcd';
filename = [dir, model];
pc_r = pcread(filename);
pt_Cloud = pc_r.Location;
pt_mat = load('C:\Users\k-secret\Desktop\Scan_corrig\Données brutes\Scan Autun 14-10-2015\HK-545_i_14-Oct-2015_ver1_points.mat');
pt_mat = [pt_mat.X3', pt_mat.Y3', pt_mat.Z3'];
% [out,tnorm]=Surf_triangulation(pt_mat);

tr = triangulation(boundary(pt_mat, 1), pt_mat);
neighbors(tr,1); %

tri = tr(:,:);

figure(1)
trisurf(tri, pt_mat(:,1),pt_mat(:,2),pt_mat(:,3), 'FaceAlpha', 1);

% figure(2)
% TR = delaunayTriangulation(pt_mat);
% tri2 = TR(:,:);
% trisurf(tri2,pt_mat(:,1),pt_mat(:,2),pt_mat(:,3),'FaceAlpha',1)


% Normal vector of triangle :
    % for trangle p1,p2,p3
for i = 1 : length(tri)
    p1 = tr.Points(tr.ConnectivityList(i,:),1);
    p2 = tr.Points(tr.ConnectivityList(i,:),2);
    p3 = tr.Points(tr.ConnectivityList(i,:),3);
    A = p2 - p1;
    B = p3 - p1;
    C = p3 - p2;
    Nx = A(2) * B(3) - A(3) * B(2);
    Ny = A(3) * B(1) - A(1) * B(3);
    Nz = A(1) * B(2) - A(2) * B(1);
    N = [Nx, Ny, Nz];
    Alpha_A(i) = dot(N,A);
    Alpha_B(i) = dot(N,B);
    Alpha_C(i) = dot(N,C);

    Alpha_A_bin(i) = abs(Alpha_A(i))/Alpha_A(i);
    Alpha_B_bin(i) = abs(Alpha_B(i))/Alpha_B(i);
    Alpha_C_bin(i) = abs(Alpha_C(i))/Alpha_C(i);

    if(Alpha_A(i) == 0)
        Alpha_A_bin(i) = Alpha_A(i);
    end
    if(Alpha_B(i) == 0)
        Alpha_B_bin(i) = Alpha_B(i);
    end
    if(Alpha_C(i) == 0)
        Alpha_C_bin(i) = Alpha_C(i);
    end
    
end
Alpha = [Alpha_A_bin; Alpha_B_bin; Alpha_C_bin];

Unknown = [1,1,-1; -1,1,1; 1,-1,1;
           1,0,-1; -1,1,0; 0,-1,1; 
           -1,-1,1; 1,-1,-1; -1,1,-1];

for i  = 1 : length(Alpha)
    testmem = ismember(Unknown(:,:), Alpha(:,i));
    for j = 1 : length(testmem)

        carac_triangles(j,i) = prod((testmem(j,:)),'all');
    
    end

    if(any(carac_triangles(:,i)))
        carac_triangles(j+1,i) = 3; %Unknown
    else

        if(ismember(1, Alpha(:,i)) == 1)
            carac_triangles(j+1,i) = 2; %convex
        elseif(ismember(-1, Alpha(:,i)) == 1)
            carac_triangles(j+1,i) = 1; %convave
        else
            carac_triangles(j+1,i) = 0; %flat

        end
    end
end

for i = 1 : length(carac_triangles)
    j = 1;
    if(carac_triangles(10,i) == 2)
        neighborhood = neighbors(tr,i);
        srch_convex = carac_triangles(10,neighborhood);
        seg_test{i,j} = i;
        while(length(srch_convex(srch_convex == 2 | srch_convex == 0)) >= 1) %tant que j'ai au moins 1 voisin convex           
            
            newmesh = neighborhood(srch_convex == 2 | srch_convex == 0);
            

            if(length(newmesh)>1)
                for k = 1 : length(newmesh)
                    j = j+1;
                    seg_test{i,j} = newmesh(k);
                    neighborhood = neighbors(tr,newmesh(k));
                    neighborhood = neighborhood(~ismember(neighborhood,[seg_test{i,:}]));
                    srch_convex = carac_triangles(10,neighborhood);
%                     while(length(srch_convex(srch_convex == 2 | srch_convex == 0)) >= 1)
%                         j = j+1;
%                         newmesh_2 = neighborhood(srch_convex == 2);
%                         seg_test{i,j} = newmesh_2;
%                         neighborhood = neighbors(tr,newmesh_2);
%                         neighborhood = neighborhood(~ismember(neighborhood,[seg_test{i,:}]));
%                         srch_convex = carac_triangles(10,neighborhood);
%                     end
                end
            else
                j = j+1;
                seg_test{i,j} = newmesh;
                neighborhood = neighbors(tr,newmesh);
                neighborhood = neighborhood(~ismember(neighborhood,[seg_test{i,:}]));
                srch_convex = carac_triangles(10,neighborhood);
            end

            

        end
    end


end
% 
% figure(1)
% hold on
% title('Output Triangulation','fontsize',14)
% axis equal
% trisurf(out,pt_mat(:,1),pt_mat(:,2),pt_mat(:,3),'facecolor','c','edgecolor','b')%plot della superficie trattata
% view(3);
% axis vis3d
