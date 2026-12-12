function xx = key3note(X, keynum, dur, fs)
% KEY3NOTE Produce a sinusoidal waveform shaped by an envelope,
% corresponding to a given piano key number
%
% usage: xx = key3note(X, keynum, dur, fs)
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

xx = real( X*exp(1j*2*pi*freq*tt) );

% Apply the envelope
xx = xx.*ee;
end
