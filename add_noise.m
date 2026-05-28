function [f] = add_noise(f,amp_noise)

    f(:,1) = f(:,1) + (amp_noise * randn(length(f),1));
    f(:,2) = f(:,2) + (amp_noise * randn(length(f),1));

end