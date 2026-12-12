function show_spectrogram(xx, fs, win_len, method)
% SHOW_SPECTROGRAM Plot a spectrogram (time on x, frequency in Hz on y)
%
% usage: show_spectrogram(xx, fs)
%        show_spectrogram(xx, fs, win_len)
%        show_spectrogram(xx, fs, win_len, method)
%
% xx      = the signal
% fs      = sampling rate in Hz
% win_len = (optional) window length in samples, default 512
% method  = (optional) 'auto' (default) uses specgram(), or spectrogram()
%           from the Signal Processing Toolbox if either exists;
%           'fft' always uses the short-time FFT written below with
%           base MATLAB only (this is what stands in for plotspec(), which
%           needs the DSP First toolbox)
%
% The labels are added here, add the title after calling.

if nargin < 3 || isempty(win_len)
    win_len = 512;
end
if nargin < 4
    method = 'auto';
end

hop = round(win_len/2);                   % 50% overlap

if strcmp(method, 'auto') && exist('specgram', 'file')
    specgram(xx, win_len, fs);
else
    if strcmp(method, 'auto') && exist('spectrogram', 'file')
        [S, ff, tt] = spectrogram(xx, win_len, hop, win_len, fs);
        S = abs(S);
    else
        % Short-time FFT: slide a Hann window along the signal, FFT each piece
        w = 0.5 - 0.5*cos(2*pi*(0:win_len-1)'/(win_len-1));
        xx = xx(:);
        nframes = floor((numel(xx) - win_len)/hop) + 1;
        S = zeros(win_len/2 + 1, nframes);
        for kk = 1:nframes
            seg = xx((kk-1)*hop + (1:win_len)) .* w;
            F = fft(seg);
            S(:,kk) = abs(F(1:win_len/2 + 1));
        end
        tt = ((0:nframes-1)*hop + win_len/2)/fs;
        ff = (0:win_len/2)*fs/win_len;
    end
    imagesc(tt, ff, 20*log10(S + 1e-6));
    axis xy
    colorbar
end
xlabel('Time (s)');
ylabel('Frequency (Hz)');
end
