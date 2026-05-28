function is_inside = isPointInsidePolygon(point, polygon)
% x, y are the coordinates of the point to check
% figX, figY are the coordinates of the vertices of the figure
% Returns true if the point is inside the figure, false otherwise
x = point(:,1);
y = point(:,2);
figX = polygon(:,1);
figY = polygon(:,2);
% Get the number of vertices of the figure
numVertices = length(figX);

% Initialize the winding number to zero
windingNumber = 0;

% Iterate through each edge of the figure
for i = 1:numVertices
    % Get the endpoints of the edge
    x1 = figX(i);
    y1 = figY(i);
    j = mod(i, numVertices) + 1; % Get the index of the next vertex (wrap around if at end)
    x2 = figX(j);
    y2 = figY(j);
    
    % Check if the point is above, below, or on the edge
    if (y1 <= y && y2 > y) || (y1 > y && y2 <= y)
        % Calculate the x-coordinate of the intersection of the edge and the y-coordinate of the point
        xIntersection = (y - y1) * (x2 - x1) / (y2 - y1) + x1;
        
        % Update the winding number if the intersection is to the right of the point
        if xIntersection > x
            windingNumber = windingNumber + 1;
        end
    end
end

% If the winding number is odd, the point is inside the figure
is_inside = (mod(windingNumber, 2) == 1);
end