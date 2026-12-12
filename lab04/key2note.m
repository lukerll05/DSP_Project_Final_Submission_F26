function xx = key2note(X, keynum, dur, fs)
% KEY2NOTE Produce a sinusoidal waveform corresponding to a
% given piano key number
%
% usage: xx = key2note(X, keynum, dur)
%        xx = key2note(X, keynum, dur, fs)
%
% xx = the output sinusoidal waveform, indexed by samples
% X = complex amplitude for the sinusoid, X = A*exp(j*phi).
% keynum = the piano keyboard number of the desired note
% dur = the duration (in seconds) of the output note
% fs = (optional) sampling rate in Hz, default 11025
%

if nargin < 4
    fs = 11025;
end

tt = (0:round(dur*fs)-1)/fs;   % exactly dur*fs samples, so back-to-back
                               % notes don't overlap by one sample

% Get the number of steps from A4
d_steps = keynum - 49;
A4 = 440;
freq = A4 * 2^(d_steps/12);
xx = real( X*exp(1j*2*pi*freq*tt) );
end
