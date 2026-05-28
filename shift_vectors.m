function [min_dist, shifted_x] = shift_vectors(x, y)
%SHIFT_VECTORS Shift two vectors to determine which value has the minimum distance
%   [MIN_DIST, SHIFTED_X] = SHIFT_VECTORS(X, Y) shifts vector X within vector
%   Y to determine when the Euclidean distance between the two vectors is
%   minimum. The function assumes that X and Y have the same length, and
%   returns the minimum distance MIN_DIST and the shifted X vector
%   SHIFTED_X that has the minimum distance.

    % Calculate the distances for each possible shift
    num_shifts = length(x);
    distances = zeros(num_shifts, 1);
    for shift = 0:num_shifts-1
        distances(shift+1) = norm(x - y(shift+1:shift+length(x)-1));
    end
    
    % Find the minimum distance and its index
    [min_dist, min_idx] = min(distances);
    
    % Shift X to minimize distance and return it
    shifted_x = circshift(x, [0 min_idx-1]);
end
