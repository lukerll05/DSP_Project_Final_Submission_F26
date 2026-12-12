function xx = key4note(X, keynum, dur, fs)
% KEY4NOTE Produce a waveform with the first 5 harmonics, shaped by one
% shared envelope, corresponding to a given piano key number
%
% usage: xx = key4note(X, keynum, dur, fs)
%
% xx = the output waveform
% X = complex amplitude for the sinusoid, X = A*exp(j*phi).
% keynum = the piano keyboard number of the desired note
% dur = the duration (in seconds) of the output note
% fs = sampling rate in Hz

ee = envelope(dur, fs);

tt = (0:length(ee)-1)/fs;

% Get the number of steps from A4
d_steps = keynum - 49;
A4 = 440;
freq = A4 * 2^(d_steps/12);

amps = [1, 0.5, 0.33333, 0.25, 0.2];
xx = zeros(size(tt));
for k = 1:numel(amps)
    % Skip harmonics at or above Nyquist (they would alias)
    if k*freq >= fs/2
        continue
    end
    xx = xx + amps(k)* real( X*exp(k*1j*2*pi*freq*tt) );
end

% Apply the envelope
xx = xx.*ee;
end
