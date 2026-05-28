idx_corr = double.empty;
for i = 1 : 15 : length(corr)

    [val,idx] = min(corr(i:i+10-1));
    idx_corr = [idx_corr;corr(idx+i-1,:)];

end