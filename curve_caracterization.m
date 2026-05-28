clear
close all
clc
F = cell.empty;
% 
% N_model = ['42-a'; '42-b'];
% directory = '22-May-2015';
% N_model = ['420_b' ; '420_c'];
% directory = '30-Sep-2015';
% N_model = ['430_c' ; '430_d' ; '430_c' ; '430_d' ; '430_e'];
% directory = '30-Sep-2015';
N_model = {'545_ab' ; '545_c' ; '545_gh'; '545_d'; '545_e'; '545_f' ; '545_i' ; '545_jk'};
directory = '14-Oct-2015';
% N_model = {'488_a'; '488_b'};
% directory = '01-Oct-2015';
% N_model = {'120-a'; '120-c'; '120-c'};
% directory = '17-Jun-2015';
% N_model = {'233_a'; '233_c'};
% directory = {'09-Sep-2015'};
% N_model = {'609'};
% directory = {'15-Oct-2015'; '15-Oct-2015_V'};
% N_model = {'857'};
% directory = ['10-Nov-2015'];

[Pt_Ring, Ring, n_Ring] = load_pcd(directory,N_model);

load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{4} '_' directory '_ver1_2D.mat'])
figure(1)
imshow(fliplr(image2d))
load(['C:\Users\k-secret\Desktop\Scan_corrig\2D\HK-' N_model{3} '_' directory '_ver1_2D.mat'])
figure(2)
imshow(fliplr(image2d))



% mkdir ('C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics');

% for i = 1 : size(N_model,1)
%     mkdir (['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i}]);
%     Resolution = 3;
% %         Data = cell.empty;
%     temp = cell.empty;
%     watch = 1;
% 
%     while(true)
%         for j = 1 : n_Ring(i)
%             Fig{i}{j} = [Pt_Ring{i}(j).Location(:,1), Pt_Ring{i}(j).Location(:,2), Pt_Ring{i}(j).Location(:,3)];        
%             %Curvature caracterisation with or without centroid (true of false)
%             [K_curve, Radius_1, Orientation_mat_t, detO, c, alpha, prim_direction, rho, theta, rho_theta_d, rho_theta, d1, d2, dim, Radius_2, Rough] = curvatures(Fig{i}{j}, Resolution-1);      
%             Data{i}{j} = table(c, rho, theta, rho_theta, rho_theta_d, alpha, prim_direction, d1, d2, Radius_2, Rough, detO);
%         end
%         temp{Resolution} = Data;
%         R = temp{Resolution};
%         save(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_' num2str(Resolution) '.mat'], 'R');
%         if ((mean(temp{Resolution}{i}{j}.Rough) >= 0.9) || (mean(temp{Resolution}{i}{j}.Rough) == watch) || (isnan(mean(temp{Resolution}{i}{j}.Rough)) == 1))
%             disp(mean(temp{Resolution}{i}{j}.Rough))
%             disp(Resolution)
%             temp{Resolution} = [];
%             break;
%         end
%         watch = (mean(temp{Resolution}{i}{j}.Rough));
%         disp(mean(temp{Resolution}{i}{j}.Rough))
%         Resolution = Resolution + 2;
%     end
% %         F{i} = temp;
% end

% for d = 1 : size(directory,1)
%     for i = 1 : size(N_model,1)
%         mkdir (['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '_' directory{d}]);
%         Resolution = 3;
% %         Data = cell.empty;
%         temp = cell.empty;
%         watch = 1;
%         disp(N_model{i})
%     
%         while(true)
%             for j = 1 : n_Ring(i)
%                 Fig{d}{i}{j} = [Pt_Ring{d}{i}(j).Location(:,1), Pt_Ring{d}{i}(j).Location(:,2), Pt_Ring{d}{i}(j).Location(:,3)];        
%                 %Curvature caracterisation with or without centroid (true of false)
%                 [K_curve, Radius_1, Orientation_mat_t, detO, c, alpha, prim_direction, rho, theta, rho_theta_d, rho_theta, d1, d2, dim, Radius_2, Rough] = curvatures(Fig{d}{i}{j}, Resolution-1);      
%                 Data{d}{i}{j} = table(c, rho, theta, rho_theta, rho_theta_d, alpha, prim_direction, d1, d2, Radius_2, Rough, detO);
%             end
%             temp{Resolution} = Data{d};
%             R = temp{Resolution};
%             save(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '_' directory{d} '/HK-' N_model{i} '_' directory{d} '_res_' num2str(Resolution) '.mat'], 'R');
%             if ((mean(temp{Resolution}{i}{j}.Rough) >= 0.9) || (mean(temp{Resolution}{i}{j}.Rough) == watch) || (isnan(mean(temp{Resolution}{i}{j}.Rough)) == 1))
%                 disp(mean(temp{Resolution}{i}{j}.Rough))
%                 disp(Resolution)
%                 temp{Resolution} = [];
%                 break;
%             end
%             watch = (mean(temp{Resolution}{i}{j}.Rough));
%             disp(mean(temp{Resolution}{i}{j}.Rough))
%             Resolution = Resolution + 2;
%         end
% %         F{i} = temp;
%     end
% end

for i = 1 : size(N_model)

    Figure(i) = load(['C:/Users/k-secret/Desktop/Save_matlab_acquisition/Figure_caracteristics/HK-' N_model{i} '/HK-' N_model{i} '_res_3.mat']);

end

Figure_1 = Figure(3).R;
Figure_2 = Figure(4).R;
n_ring_1 = 100;
n_ring_2 = 99;
figure(3)
scatter(Pt_Ring{3}(n_ring_1).Location(:,1),Pt_Ring{3}(n_ring_1).Location(:,2))
figure(4)
scatter(Pt_Ring{4}(n_ring_2).Location(:,1),Pt_Ring{4}(n_ring_2).Location(:,2))


% Figure_1 = vertcat(Figure{1}{Ring});
% Figure_2 = vertcat(Figure{2}{Ring});
% 
% figure(1)
% subplot(2,2,[1,2])
% scatter(Figure_1(:,1),Figure_1(:,2))
% hold on
% scatter(Figure_1(1,1),Figure_1(1,2),'r*');
% scatter(Figure_1(2,1),Figure_1(2,2),'g*');
% scatter(Figure_1(3,1),Figure_1(3,2),'b*');
% hold off
% subplot(2,2,[3,4])
% plot(F{1}{Ring}.rho_theta)
% hold on
% yline(mean(F{1}{Ring}.rho_theta))
% txt = ['mean rho alpha centroid ' num2str(mean(F{1}{Ring}.rho_theta))];
% text(Ring,4,txt)
% txt = ['var rho alpha centroid ' num2str(var(F{1}{Ring}.rho_theta))];
% text(Ring,3,txt)
% hold off
% 
% figure(2)
% subplot(2,2,[1,2])
% scatter(Figure_2(:,1),Figure_2(:,2))
% hold on
% scatter(Figure_2(1,1),Figure_2(1,2),'r*');
% scatter(Figure_2(2,1),Figure_2(2,2),'g*');
% scatter(Figure_2(3,1),Figure_2(3,2),'b*');
% hold off
% subplot(2,2,[3,4])
% plot(F{2}{Ring}.rho_theta)
% hold on
% yline(mean(F{2}{Ring}.rho_theta))
% txt = ['mean rho alpha centroid ' num2str(mean(F{2}{Ring}.rho_theta))];
% text(Ring,4,txt)
% txt = ['var rho alpha centroid ' num2str(var(F{2}{Ring}.rho_theta))];
% text(Ring,3,txt)
% hold off

% D1 = double.empty;
% D2 = double.empty;
% curvefig_1 = sort((360-Figure_1.R{1,100}.alpha*180/pi).*Figure_1.R{1,100}.c, 'descend');
% curvefig_2 = sort((360-Figure_2.R{1,100}.alpha*180/pi).*Figure_2.R{1,100}.c, 'descend');
% 
% curvefig_1 = sort((pi-Figure_1{100}.alpha).*Figure_1{100}.c, 'descend');
% curvefig_2 = sort((pi-Figure_2{100}.alpha).*Figure_2{100}.c, 'descend');

% curvefig_1 = (180-Figure_1{n_ring_1}.alpha*180/pi).*Figure_1{n_ring_1}.c;
% curvefig_2 = (180-Figure_2{n_ring_2}.alpha*180/pi).*Figure_2{n_ring_2}.c;
% 
% curvefig_1 = nonzeros(curvefig_1);
% curvefig_2 = nonzeros(curvefig_2);

% curvefig_1(curvefig_1 == 0) = inf;
% curvefig_2(curvefig_2 == 0) = inf;

% curvefig_1 = curvefig_1(~isnan(curvefig_1));
% curvefig_2 = curvefig_2(~isnan(curvefig_2));

[curvefig_1,idx_curve_1] = sort((180-Figure_1{n_ring_1}.alpha*180/pi).*Figure_1{n_ring_1}.c, 'descend');
[curvefig_2,idx_curve_2] = sort((180-Figure_2{n_ring_2}.alpha*180/pi).*Figure_2{n_ring_2}.c, 'descend');
% 
% curvefig_1 = sortrows([idx_curve_1,curvefig_1,(1:length(Figure_1{n_ring_1}.alpha*180/pi))']);
% curvefig_2 = sortrows([idx_curve_2,curvefig_2,(1:length(Figure_2{n_ring_2}.alpha*180/pi))']);

curvefig_1 = [curvefig_1,idx_curve_1,(1:length(Figure_1{n_ring_1}.alpha*180/pi))'];
curvefig_2 = [curvefig_2,idx_curve_2,(1:length(Figure_2{n_ring_2}.alpha*180/pi))'];

curvefig_1 = [curvefig_1(curvefig_1(:,1) >= 30 & curvefig_1(:,1) <= 150,:);curvefig_1(curvefig_1(:,1) <= -30 & curvefig_1(:,1) >= -150,:)];
% curvefig_2 = [curvefig_2( find(curvefig_2(:,1) >= 45 & curvefig_2(:,1) <= 135),:);curvefig_2( find(curvefig_2(:,1) <= -45 & curvefig_2(:,1) >= -135),:)];
% curvefig_1(:,1) = [];
% curvefig_2(:,1) = [];

% roughness = 1;
% j = 1;
% for i = 1 : size(curvefig_1,1)
% 
%     while (roughness <= 1)
% 
%         p = polyfit(Pt_Ring{3}(n_ring_1).Location(curvefig_1(1,2)+(0:j),1),Pt_Ring{3}(n_ring_1).Location(curvefig_1(1,2)+(0:j),2),2);
%         f = polyval(p,Pt_Ring{3}(n_ring_1).Location(curvefig_1(1,2)+(0:j),1));
%         y = erf(Pt_Ring{3}(n_ring_1).Location(curvefig_1(1,2)+(0:j),1));
%         roughness = y-f;
% 
%     end
% 
% end
for i = 1 : size(curvefig_1,1)
    for j = 1 : size(curvefig_2,1)

        matrix_match(i,j) = abs(curvefig_1(i)+curvefig_2(j));

    end
%     test_match_2(i) = min(test_match(i,:));
end

for i = 1 : size(matrix_match,2)

     [dist_test_match(i),idx_match_f1(i)] = min(matrix_match(:,i));
     idx_match_f2(i) = i;
 
end
match = [curvefig_1(idx_match_f1,2)';curvefig_2(idx_match_f2,2)'];

for i = 1 : size(matrix_match,1)

     [~,idx_match_f1_2(i)] = min(matrix_match(i,:));
     
end


% new_curvefig_1 = zeros(1,size(curvefig_1,1));

% for i = 1 : size(index_match,2)
% 
%     new_curvefig_1(curvefig_1 == curvefig_1(index_match(i))) = 1;
%     
% end

% for i = 1 : size(new_curvefig_1,2)
% 
%     if (new_curvefig_1(i) == 0)       
%         match2(:,i) = nan;
%     end
% end

new_curvefig_2 = zeros(1,size(curvefig_2,1));

for i = 1 : size(idx_match_f1_2,2)

    new_curvefig_2(curvefig_2 == curvefig_2(idx_match_f1_2(i))) = 1;
    
end

for i = 1 : size(new_curvefig_2,2)

    if (new_curvefig_2(i) == 0)       
        match(:,i) = nan;
        dist_test_match(i) = nan;
    end
end



% for i = 1 : size(new_curvefig_1,2)
%     if (i == 1)
%         if (new_curvefig_1(i+1) == 1)
%             matchfig1(i) = new_curvefig_1(i);
%         else
%             matchfig1(i) = 0;
%         end
%     elseif (i == size(new_curvefig_1,2))
%         if (new_curvefig_1(i-1) == 1)
%             matchfig1(i) = new_curvefig_1(i);
%         else
%             matchfig1(i) = 0;
%         end
%     else
%         if ((new_curvefig_1(i-1) == 1 && new_curvefig_1(i+1)) == 1)
%             matchfig1(i) = new_curvefig_1(i);
%         else
%             matchfig1(i) = 0;
%         end
%     end
%     
% end

% closestValue_1 = curvefig_1(unique(index_match));
% 
% for i = 1 : size(closestValue_1,1)
%     for j = 1 : size(curvefig_1,1)
%         if (closestValue_1(i) == curvefig_1(j))
%             lala(i,j) = 1;
%         else
%             lala(i,j) = 0;
%         end
%     end
% end

% k = 1;
% toto = double.empty;
% temp = double.empty;
% 
% for i = 1 : size(index_match,2)-1
%     temp = test_min_match(i);
%     if index_match(i) ~= index_match(i+1)
%         toto = min(temp);
%         index_match_2(k) = find(test_min_match == toto);%index figure2
%         k = k+1;
%         temp = double.empty;
%     end
% end
% disp(size(unique(index_match(logical(new_curvefig_2'))),2))
% disp(size(unique(index_match2(logical(new_curvefig_1'))),2))

% fn = figure(5);
% x = rand(length(index_match(logical(new_curvefig_2'))),1);
% scatter(Pt_Ring{3}(100).Location(:,1), Pt_Ring{3}(100).Location(:,2),60)
% cmap = jet(length(x)); % Make 1000 colors.
% hold on
% scatter(Pt_Ring{3}(100).Location(index_match(logical(new_curvefig_2')),1), Pt_Ring{3}(100).Location(index_match(logical(new_curvefig_2')),2),20,cmap,'filled')
% % position = intersect(find(Pt_Ring{3}(100).Location(index_match(logical(new_curvefig_2')),1) == cursor_info.Position(1)), find(Pt_Ring{3}(100).Location(index_match(logical(new_curvefig_2')),2) == cursor_info.Position(2)));
% hold off
% 
% dcm = datacursormode(fn);
% datacursormode on
% set(dcm, 'updatefcn', @myFunction)
% 
% figure(6)
% % scatter(Pt_Ring{4}(100).Location(:,1), Pt_Ring{4}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{4}(100).Location(index_match2(logical(new_curvefig_1')),1), Pt_Ring{4}(100).Location(index_match2(logical(new_curvefig_1')),2))
% hold off

fn = figure(5);
match_fig = match(1,~isnan(match(1,:)));
x = rand(length(match_fig),1);
cmap = jet(length(x));
scatter(Pt_Ring{3}(n_ring_1).Location(:,1), Pt_Ring{3}(n_ring_1).Location(:,2),60)
hold on
scatter(Pt_Ring{3}(n_ring_1).Location(match_fig,1), Pt_Ring{3}(n_ring_1).Location(match_fig,2),20,cmap,'filled')

match_fig_2 = match(2,~isnan(match(2,:)));
x = rand(length(match_fig_2),1);
cmap = jet(length(x));
scatter(Pt_Ring{4}(n_ring_2).Location(:,1)+50, Pt_Ring{4}(n_ring_2).Location(:,2)-110,60)
scatter(Pt_Ring{4}(n_ring_2).Location(match_fig_2,1)+50, Pt_Ring{4}(n_ring_2).Location(match_fig_2,2)-110,20,cmap,'filled')
for i = 1 : length(match_fig)
    line([Pt_Ring{3}(n_ring_1).Location(match_fig(i),1) , Pt_Ring{4}(n_ring_2).Location(match_fig_2(i),1)+50] , [Pt_Ring{3}(n_ring_1).Location(match_fig(i),2), Pt_Ring{4}(n_ring_2).Location(match_fig_2(i),2)-110])
end
hold off

dcm = datacursormode(fn);
datacursormode on
set(dcm, 'updatefcn', @myFunction)

% figure(7)
% temp = ~isnan(match(1,:));
% match_fig_1 = match(1,:);
% x = rand(length(match_fig_1(temp)),1);
% cmap = jet(length(x));
% scatter(Pt_Ring{3}(100).Location(match_fig_1(temp),1), Pt_Ring{3}(100).Location(match_fig_1(temp),2),20,cmap,'filled')



function output_txt = myFunction(obj,event_obj)
    % Display the position of the data cursor
    % obj          Currently not used (empty)
    % event_obj    Handle to event object
    % output_txt   Data cursor text string (string or cell array of strings).
    
    pos = get(event_obj,'Position');
    
    % Import x and y
    x = get(get(event_obj,'Target'),'XData');
    y = get(get(event_obj,'Target'),'YData');
    
    % Find index
    index_x = find(x == pos(1));
    index_y = find(y == pos(2));
    index = intersect(index_x,index_y);
    
    % Set output text
    output_txt = {['X: ',num2str(pos(1),4)], ...
                  ['Y: ',num2str(pos(2),4)], ...
                  ['Index: ', num2str(index)]};
    
    % If there is a Z-coordinate in the position, display it as well
    if length(pos) > 2
        output_txt{end+1} = ['Z: ',num2str(pos(3),4)];
    end
end

% figure(6)
% scatter(Pt_Ring{4}(100).Location(:,1), Pt_Ring{4}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{4}(100).Location(logical(matchfig2),1), Pt_Ring{4}(100).Location(logical(matchfig2),2))
% hold off

% curvefig_1 = curvefig_1(~isnan(curvefig_1));
% curvefig_2 = curvefig_2(~isnan(curvefig_2));



% [Hx1,Hy1] = find_curve(Pt_Ring{1}(Ring));
% [Hx2,Hy2] = find_curve(Pt_Ring{2}(Ring));
% 
% curvefig_1 = sort(Hy1, 'descend')';
% curvefig_2 = sort(Hy2, 'descend')';
% curvefig_1 = Hx1';
% curvefig_2 = Hx2';
% curve = curvefig_1.*curvefig_2';
% thresh = 0.005;
% for i = 1 : size(curvefig_2,1)
% %     for j = 1 : size(curvefig_2,1)
%         
% %         if ((Figure_1.R{Ring}.c(i) ~= Figure_2.R{Ring}.c(j)))
% %             D1(i,j) = (sqrt(sum((Figure_1.R{Ring}.d1(i) - Figure_2.R{Ring}.d1(j)).^2,2)));
% %             D2(i,j) = (sqrt(sum((Figure_1.R{Ring}.d2(i) - Figure_2.R{Ring}.d2(j)).^2,2)));
% % 
% %             Angle(i,j) = (sqrt(sum((Figure_1.R{Ring}.alpha(i) - Figure_2.R{Ring}.alpha(j)).^2,2)));
% %         else
% %             D1(i,j) = nan;
% %             D2(i,j) = nan;
% %             Angle(i,j) = nan;
% %         end
% %         if ((curvefig_1(i) == curvefig_2(j)) )
% %             match_1(i,j) = 1;
% %         else
% %             match_1(i,j) = 0;
% %         end
% %             tolerance(j) = thresh*curvefig_2(j);
% %             difference(i,j) = abs(curvefig_1(i)-(curvefig_2(j)));
% %             inTolerenceIndexes_curve(i,j) = difference(i,j) < tolerance(j);
% %         end
%     [~,nearidx_1(i)] = min(abs(curvefig_1 - curvefig_2(i)));
% %     end
% end
% nearVal_1 = curvefig_1(unique(nearidx_1));

% for i = 1 : size(curvefig_1,1) 
%     [~,nearidx_2(i)] = (min(abs(curvefig_2 - curvefig_1(i))));
% end
% nearVal_2 = curvefig_2(unique(nearidx_2));

% A = repmat(curvefig_1,[1 length(curvefig_2)]);
% [minValue_1,closestIndex_1] = min(abs(A-curvefig_2'));


% A = repmat(curvefig_2,[1 length(curvefig_1)]);
% [minValue_2,closestIndex_2] = min(abs(A-curvefig_1'));
% closestValue_2 = curvefig_2((closestIndex_2));

% k = 1;
% toto = double.empty;
% temp = double.empty;
% 
% for i = 1 : size(closestIndex_1,2)-1
%     temp(i) = minValue_1(i);
%     if closestIndex_1(i) < closestIndex_1(i+1)
%         toto(k) = min(nonzeros(temp));
%         closestIndex_2(k) = find(minValue_1 == toto(k));%index figure2
%         k = k+1;
%         temp = double.empty;
%     end
% end

% closestIndex_1 = unique(closestIndex_1); %index figure1
% closestValue_1 = curvefig_1((closestIndex_1));
% 
% closestValue_2 = curvefig_2((closestIndex_2));
% 
% match = [closestIndex_2 ; closestIndex_1(1:end-1)];

% toto2 = find(toto < mean(toto));
% 
% for i = 1 : size(toto2,2)
% 
%     indexValue_1(i) = find(minValue_1 == toto(toto2(i)));
% 
% end
% 
% closestValue_1 = closestValue_1(indexValue_1);
% 
% k = 1;
% toto = double.empty;
% temp = double.empty;
% for i = 1 : size(closestIndex_2,2)-1
%     temp(i) = minValue_2(i);
%     if closestIndex_2(i) < closestIndex_2(i+1)
%         toto(k) = min(nonzeros(temp));
%         toto2(k) = find(minValue_2 == toto(k));
%         k = k+1;
%         temp = double.empty;
%     end
% end
% 
% closestValue_2 = closestValue_2(toto2);

% for i = 1 : size(closestValue_1,1)
%     for j = 1 : size(curvefig_1,1)
%         if (closestValue_1(i) == curvefig_1(j))
%             lala(j) = 1;
%         end
%     end
% end
% 
% for i = 1 : size(closestValue_2,1)
%     for j = 1 : size(curvefig_2,1)
%         if (closestValue_2(i) == curvefig_2(j))
%             lala2(j) = 1;
%         end
%     end
% end
% 
% for i = 1 : size(lala,2)
%     if (i == 1)
%         if (lala(i+1) == 1)
%             matchfig1(i) = lala(i);
%         else
%             matchfig1(i) = 0;
%         end
%     elseif (i == size(lala,2))
%         if (lala(i-1) == 1)
%             matchfig1(i) = lala(i);
%         else
%             matchfig1(i) = 0;
%         end
%     else
%         if ((lala(i-1) == 1 && lala(i+1)) == 1)
%             matchfig1(i) = lala(i);
%         else
%             matchfig1(i) = 0;
%         end
%     end
%     
% end
% 
% for i = 1 : size(lala2,2)
%     if (i == 1)
%         if (lala2(i+1) == 1)
%             matchfig2(i) = lala2(i);
%         else
%             matchfig2(i) = 0;
%         end
%     elseif (i == size(lala2,2))
%         if (lala2(i-1) == 1)
%             matchfig2(i) = lala2(i);
%         else
%             matchfig2(i) = 0;
%         end
%     else
%         if ((lala2(i-1) == 1 && lala2(i+1)) == 1)
%             matchfig2(i) = lala2(i);
%         else
%             matchfig2(i) = 0;
%         end
%     end
%     
% end

% for i = 1 : size(inTolerenceIndexes_curve,1)
%     for j = 1 : size(inTolerenceIndexes_curve,2)
%         if (j == 1)
%             if (inTolerenceIndexes_curve(i,j+1) == 1)
%                 matchfig1(i,j) = inTolerenceIndexes_curve(i,j);
%             else
%                 matchfig1(i,j) = 0;
%             end
%         elseif (j == size(inTolerenceIndexes_curve,2))
%             if (inTolerenceIndexes_curve(i,j-1) == 1)
%                 matchfig1(i,j) = inTolerenceIndexes_curve(i,j);
%             else
%                 matchfig1(i,j) = 0;
%             end
%         else
%             if ((inTolerenceIndexes_curve(i,j-1) == 1 && inTolerenceIndexes_curve(i,j+1)) == 1)
%                 matchfig1(i,j) = inTolerenceIndexes_curve(i,j);
%             else
%                 matchfig1(i,j) = 0;
%             end
%         end
%     end
% end


% 
% tolerance = thresh*D2;
% difference = abs(D1-D2);
% inTolerenceIndexes_d1d2 = difference < tolerance;
% lala = inTolerenceIndexes_d1d2+matchfig1;
% [i,j] = find(lala == 2);

% inTolerenceIndexes = inTolerenceIndexes';
% 
% for i = 1 : size(inTolerenceIndexes,1)
%     for j = 1 : size(inTolerenceIndexes,2)
%         if (j == 1)
%             if (inTolerenceIndexes(i,j+1) == 1)
%                 matchfig2(i,j) = inTolerenceIndexes(i,j);
%             else
%                 matchfig2(i,j) = 0;
%             end
%         elseif (j == size(inTolerenceIndexes,2))
%             if (inTolerenceIndexes(i,j-1) == 1)
%                 matchfig2(i,j) = inTolerenceIndexes(i,j);
%             else
%                 matchfig2(i,j) = 0;
%             end
%         else
%             if ((inTolerenceIndexes(i,j-1) == 1 && inTolerenceIndexes(i,j+1)) == 1)
%                 matchfig2(i,j) = inTolerenceIndexes(i,j);
%             else
%                 matchfig2(i,j) = 0;
%             end
%         end
%     end
% end

% witinTolerence = curve(inTolerenceIndexes);
% [i,j] = find(curve == witinTolerence);
% [idx_match_i_1, idx_match_j_1] = find(matchfig1 == 1);
% % [idx_match_i_2, idx_match_j_2] = find(matchfig2 == 1);
% 
% idx_match_i_1 = unique(idx_match_i_1);
% idx_match_j_1 = unique(idx_match_j_1);

% idx_match_i_2 = unique(idx_match_i_2);
% idx_mah_j_2 = unique(idx_match_j_2);tc


% figure(5)
% scatter(Pt_Ring{3}(100).Location(:,1), Pt_Ring{3}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{3}(100).Location(logical(matchfig1),1), Pt_Ring{3}(100).Location(logical(matchfig1),2))
% hold off
% 
% figure(6)
% scatter(Pt_Ring{4}(100).Location(:,1), Pt_Ring{4}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{4}(100).Location(logical(matchfig2),1), Pt_Ring{4}(100).Location(logical(matchfig2),2))
% hold off

% figure(3)
% scatter(Pt_Ring{1}(100).Location(:,1), Pt_Ring{1}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{1}(100).Location(idx_match_j_2,1), Pt_Ring{1}(100).Location(idx_match_j_2,2))
% hold off
% 
% figure(4)
% scatter(Pt_Ring{2}(100).Location(:,1), Pt_Ring{2}(100).Location(:,2))
% hold on
% scatter(Pt_Ring{2}(100).Location(idx_match_i_2,1), Pt_Ring{2}(100).Location(idx_match_i_2,2))
% hold off

% distD1D2 = abs(D1-D2);

% minD1D2 = min(distD1D2);
% [i,j] = find(distD1D2 == minD1D2);
% [i,j] = find(distD1D2 < 0.1);
% minD1D2 = horzcat(i,j);

% minD1 = min(abs(D1));
% [i,j] = find(D1 == minD1);
% minD1 = horzcat(i,j);
% minD2 = min(abs(D2));
% [i,j] = find(D2 == minD2);
% minD2 = horzcat(i,j);

% 
% [i,j] = find(D2 == minD2);
% minD2 = horzcat(i,j);

% locfig_d1d2 = Pt_Ring{2}(Ring).Location(j,:);
% locfig2 = Pt_Ring{2}(Ring).Location(minD1(:,2),:);

% min_angle = min(Angle);
% % 
% for i = 1 : size(min_angle,2)
%     if (min_angle(i) < 0.01)
%         min_angle(i) = min_angle(i);
%     else
%         min_angle(i) = nan;
%     end
% end
% 
% [row,col] = find(Angle == min_angle);
% 
% ang1 = Angle(row,:);
% ang2 = Angle(:,col);
% 
% [k1,l1] = find(ang1 < 0.1);
% [k2,l2] = find(ang2 < 0.1);
% locfig_angle_1 = Pt_Ring{2}(Ring).Location(l1,:);
% locfig_angle_2 = Pt_Ring{1}(Ring).Location(l2,:);
% % 
% % figure(1)
% % scatter(Pt_Ring{2}(Ring).Location(:,1), Pt_Ring{2}(Ring).Location(:,2))
% % hold on
% % scatter(locfig_d1d2(:,1),locfig_d1d2(:,2),'*')
% 
% figure(1)
% scatter(Pt_Ring{2}(Ring).Location(:,1), Pt_Ring{2}(Ring).Location(:,2))
% hold on
% scatter(locfig_angle_1(:,1),locfig_angle_1(:,2),'*')
% 
% 
% % for i = 1 : size(locfig_angle,1)
% %     for j = 1 : size(locfig_angle,1)
% %         d(i,j) = (sqrt(sum((locfig_angle(i,1:2) - locfig_angle(j,1:2)).^2,2)));
% %     end
% % end
% 
% % minD1D2 = min(distD1D2);
% % [i,j] = find(distD1D2 == minD1D2);
% [i,j] = find(distD1D2 < 0.1);
% % minD1D2 = horzcat(i,j);
% 
% % minD1 = min(abs(D1));
% % [i,j] = find(D1 == minD1);
% % minD1 = horzcat(i,j);
% % minD2 = min(abs(D2));
% % [i,j] = find(D2 == minD2);
% % minD2 = horzcat(i,j);
% 
% % 
% % [i,j] = find(D2 == minD2);
% % minD2 = horzcat(i,j);
% 
% locfig_d1d2 = Pt_Ring{1}(Ring).Location(i,:);
% % locfig2 = Pt_Ring{2}(Ring).Location(minD1(:,2),:);
% 
% % [i,j] = find(min_angle < 0.01);
% 
% 
% % figure(3)
% % scatter(Pt_Ring{1}(Ring).Location(:,1), Pt_Ring{1}(Ring).Location(:,2))
% % hold on
% % scatter(locfig_d1d2(:,1),locfig_d1d2(:,2),'*')
% 
% figure(2)
% scatter(Pt_Ring{1}(Ring).Location(:,1), Pt_Ring{1}(Ring).Location(:,2))
% hold on
% scatter(locfig_angle_2(:,1),locfig_angle_2(:,2),'*')

%%%%%%

% rowmin_Angle = min(Angle,[],2);
% colmin_Angle = min(Angle);
% 
% [i,j] = find(rowmin_Angle == colmin_Angle);
% 
% ang1 = Angle(i,:);
% ang2 = Angle(:,j);
% 
% [k1,l1] = find(ang1 < 0.01);
% [k2,l2] = find(ang2 < 0.01);
% 
% locfig_angle_1 = Pt_Ring{1}(Ring).Location(unique(l2),:); %373
% locfig_angle_2 = Pt_Ring{2}(Ring).Location(unique(l1),:); %171
% 
% figure(1)
% scatter(Pt_Ring{2}(Ring).Location(:,1), Pt_Ring{2}(Ring).Location(:,2))
% hold on
% scatter(locfig_angle_2(:,1),locfig_angle_2(:,2),'*')
% 
% figure(2)
% scatter(Pt_Ring{1}(Ring).Location(:,1), Pt_Ring{1}(Ring).Location(:,2))
% hold on
% scatter(locfig_angle_1(:,1),locfig_angle_1(:,2),'*')
% 
% rowmin_D1D2 = min(distD1D2,[],2);
% colmin_D1D2 = min(distD1D2);
% 
% [i,j] = find(rowmin_D1D2 == colmin_D1D2);
% 
% for i = 1 : size(rowmin_D1D2,1)
%     for j = 1 : size(colmin_D1D2,2)
% 
%         if ((rowmin_D1D2(i) == colmin_D1D2(j)) && (rowmin_D1D2(i))<0.01)
%             lala(i,:) = [i,j];
%         else
%             distD1D2(i,j) = nan;
%         end
% 
%     end
% end
% 
% lala = nonzeros(lala');
% lala = reshape(lala,2,(size(lala,1)/2))';
% 
% d1d2_1 = distD1D2(i,:); %Figure 1
% d1d2_2 = distD1D2(:,j); %Figure 2
% 
% [k1,l1] = find(d1d2_1 < 0.01);
% [k2,l2] = find(d1d2_2 < 0.01);
% 
% locfig_D1D2_1 = Pt_Ring{1}(Ring).Location(lala(:,1),:); %373
% locfig_D1D2_2 = Pt_Ring{2}(Ring).Location(lala(:,2),:); %171
% 
% figure(3)
% scatter(Pt_Ring{2}(Ring).Location(:,1), Pt_Ring{2}(Ring).Location(:,2))
% hold on
% scatter(locfig_D1D2_2(:,1),locfig_D1D2_2(:,2),'*')
% 
% figure(4)
% scatter(Pt_Ring{1}(Ring).Location(:,1), Pt_Ring{1}(Ring).Location(:,2))
% hold on
% scatter(locfig_D1D2_1(:,1),locfig_D1D2_1(:,2),'*')
% scatter(Pt_Ring{1}(Ring).Location(1,1), Pt_Ring{1}(Ring).Location(1,2),'black','*')

%%%%%%%%%%

% i = 1;
% for j = 1 : size(locfig_angle,1)
%     d(i,j) = abs(locfig_angle(i,1:2)-locfig_angle(j,1:2));
%     if d(i,j) > 0.4
%         i = i+1;
%     end
% end
%%%%% Multi Résolution %%%%%
% ex = Figure_1(20:22,1:3); %Récupération de 5 points de la figure 1
% p = polyfit(ex(:,1),ex(:,2),2); %Fit avec polynome d'ordre 2
% y1 = polyval(p,ex(:,1));
% X = [ex(:,1),y1];
% figure(3)
% plot(ex(:,1),ex(:,2),'o')
% hold on
% plot(ex(:,1),y1)
% hold off

%Al-Kashi technic
% ex = Figure_1(5:7,1:2);
% ex_2(1,:) = ex(1,:)-ex(2,:);
% ex_2(3,:) = ex(3,:)-ex(2,:);
% A = ex_2(1,:);
% C = ex_2(3,:);
% B = [0,0];
% C_p = [0,ex_2(3,2)];
% BC = (sqrt(sum((C - B).^2,2)));
% BC_p = (sqrt(sum((C_p - B).^2,2)));
% BA = (sqrt(sum((A - B).^2,2)));
% CC_p = (sqrt(sum((C - C_p).^2,2)));
% AC_p = (sqrt(sum((A - C_p).^2,2)));
% a = BC;
% b = CC_p;
% c = BC_p;
% alpha_1 = (acos((-b^2+a^2+c^2)/(2*a*c)));
% a = BA;
% b = AC_p;
% alpha_2 = (acos((-b^2+a^2+c^2)/(2*a*c)));


% 
% figure(3)
% scatter(ex_2(:,1), ex_2(:,2))
% hold on
% xline(0)
% yline(0)
% plot(ex_2(:,1), ex_2(:,2))

%median technic
% A = ex(1,:);
% B = ex(2,:);
% C = ex(3,:);
% centroid = [0,0];
% AB = (sqrt(sum((A - B).^2,2)));
% BC = (sqrt(sum((B - C).^2,2)));
% ACe = (sqrt(sum((A - centroid).^2,2)));
% BCe = (sqrt(sum((B - centroid).^2,2)));
% CCe = (sqrt(sum((C - centroid).^2,2)));
% a = BC;
% b = BCe;
% c = CCe;
% alpha_3 = (acos((-b^2+a^2+c^2)/(2*a*c)));
% 
% mid = [(A(1)+C(1))/2 , (A(2)+C(2))/2];
% Bmid = (sqrt(sum((B - mid).^2,2)));
% Amid = (sqrt(sum((A - mid).^2,2)));
% a = Amid;
% b = AB;
% c = Bmid;
% % alpha_tr1 = (acos((-b^2+a^2+c^2)/(2*a*c)))*180./pi;
% a = B-A;
% b = B-mid;
% alpha_tr1 = (atan2(abs(det([a;b])),dot(a,b)))*180./pi;
% 
% MidCe = (sqrt(sum((mid - centroid).^2,2)));
% a_ = ACe;
% b_ = BCe;
% c_ = AB;

% a = B-centroid;
% b = B-A;
% % alpha_tr2 = (acos((-b_^2+a_^2+c_^2)/(2*a_*c_)))*180./pi;
% alpha_tr2 = (atan2((det([a;b])),dot(a,b)))*180./pi;
% alpha_tr2_b = 180 - alpha_tr2;
% 
% dir_prim = alpha_tr2_b-alpha_tr1;

% a = B-centroid;
% b = B-mid;
% alpha_angle = (atan2(det([a;b]),dot(a,b)));
% dir_prim_2 = 180 - alpha_angle;

% figure(4)
% scatter(ex(:,1), ex(:,2))
% hold on
% plot(ex(:,1), ex(:,2))
% scatter(mid(1), mid(2))
% plot([B(1),0],[B(2),0])
% plot([B(1),mid(1)],[B(2),mid(2)])



