clear;
close all;
Pt_Ring = pcread('Ring aquisition/HK-441_01-Oct-2015_ver1_points/Ring_60.pcd');
[H, angle_hough, offsets] = houghpoint(Pt_Ring.Location(:,(1:2)),[-pi/2,pi/2],[-max(hypot(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2))),max(hypot(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2)))],1);

plot(H)
[H2,theta,rho] = hough(Pt_Ring.Location(:,(1:2)));

% figure
% imshow(imadjust(rescale(H2)),[],...
%        'XData',angle_hough,...
%        'YData',offsets,...
%        'InitialMagnification','fit');
% xlabel('\theta (degrees)')
% ylabel('\rho')
% axis on
% axis normal 
% hold on
% colormap(gca,hot)
% 
% P = houghpeaks(H2,5,'threshold',ceil(0.3*max(H(:))));
% x = theta(P(:,2));
% y = rho(P(:,1));
% 
% plot(x,y,'s','color','white');

% lines = houghlines(Pt_Ring.Location(:,(1:2)),theta,rho,P,'FillGap',5,'MinLength',7);

% figure, scatter(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2)), hold on
% max_len = 0;
% for k = 1:length(lines)
%    xy = [lines(k).point1; lines(k).point2];
%    plot(xy(:,1),xy(:,2),'LineWidth',2,'Color','green');
% 
%    % Plot beginnings and ends of lines
%    plot(xy(1,1),xy(1,2),'x','LineWidth',2,'Color','yellow');
%    plot(xy(2,1),xy(2,2),'x','LineWidth',2,'Color','red');
% 
%    % Determine the endpoints of the longest line segment
%    len = norm(lines(k).point1 - lines(k).point2);
%    if ( len > max_len)
%       max_len = len;
%       xy_long = xy;
%    end
% end
r = 5;

[Accumulator, xdim, ydim] = houghcircle2(Pt_Ring.Location(:,(1:2)),r);
[xc,yc,R] = Landau_Smith(Pt_Ring.Location(:,1),Pt_Ring.Location(:,2));

x = Pt_Ring.Location(:,1);
y = Pt_Ring.Location(:,2);
z = Pt_Ring.Location(:,3);

plot(x,y,'*')
grid on

s = zeros(size(x)); 

for i = 2:length(x) 
    s(i) = s(i-1) + sqrt((x(i)-x(i-1))^2+(y(i)-y(i-1))^2);
end

ss = linspace(0,s(end),100);
[~, indx] = unique(x);
[~, indy] = unique(y);

xx = spline(s(indx),x(indx),ss);
yy = spline(s(indy),y(indy),ss);
% zz = spline(s,z,ss);
hold on
plot(xx,yy)
hold off