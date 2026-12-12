function xx = syn_sin(fs, L, A, w, phi)
    % Create x(t) = A * cos(w*t + phi)
    % At a given sampling frequency and length
    % Time steps at a frequency of fs
    dt = 1/fs;
    tt = (0:dt:L);
    
    % Create the signal
    xx = A.*cos(w.*tt + phi);
end