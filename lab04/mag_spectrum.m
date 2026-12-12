function [f, mag] = mag_spectrum(x, fs)
% MAG_SPECTRUM One-sided magnitude spectrum with a Hann window and
% zero padding
%
% usage: [f, mag] = mag_spectrum(x, fs)
%
% x   = the signal
% fs  = sampling rate in Hz
% f   = frequency axis (Hz)
% mag = magnitude of the spectrum

N    = numel(x);
w    = 0.5 - 0.5*cos(2*pi*(0:N-1)/(N-1));   % Hann window
nfft = 2^nextpow2(8*N);
X    = fft(x(:)'.*w, nfft);
mag  = abs(X(1:nfft/2+1));
f    = (0:nfft/2)*fs/nfft;
end
