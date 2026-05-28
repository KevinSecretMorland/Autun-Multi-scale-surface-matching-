function distance =  ang_diff (A,B)

    angular_diff = abs(A - B);
    angular_diff = min(angular_diff, 360 - angular_diff);
    
    % Distance euclidienne entre les matrices d'angles
    distance = sqrt(sum(angular_diff(:).^2));
end