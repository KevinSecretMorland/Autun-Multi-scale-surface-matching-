function [min_dist, shifted_y] = shift_vectors_corr(x, y)
%SHIFT_VECTORS_CORR Shift two vectors to determine which value has the minimum distance
%   [MIN_DIST, SHIFTED_X] = SHIFT_VECTORS_CORR(X, Y) shifts vector X within
%   vector Y to determine when the Euclidean distance between the two vectors
%   is minimum using cross-correlation. The function assumes that X and Y
%   have the same length, and returns the minimum distance MIN_DIST and the
%   shifted X vector SHIFTED_X that has the minimum distance.

    % Calculate the cross-correlation between X and Y
    [c,a] = xcorr(x, y)
    
    % Find the index of the maximum correlation
    [~, max_idx] = max((c))
    
    % Calculate the shift required to align the vectors
    shift = max_idx - length(x)
    
    % Shift X to minimize distance and return it
    shifted_y = circshift(y, shift);
    min_dist = norm(shifted_y - x);
end