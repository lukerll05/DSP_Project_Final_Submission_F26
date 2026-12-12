function xx = key5note(X, keynum, dur, fs)
% KEY5NOTE Produce a piano-like waveform corresponding to a
% given piano key number, built from 10 harmonics that each
% have their own frequency-dependent envelope
%
% usage: xx = key5note(X, keynum, dur, fs)
%
% xx = the output waveform
% X = complex amplitude for the sinusoid, X = A*exp(j*phi).
% keynum = the piano keyboard number of the desired note
% dur = the duration (in seconds) of the output note

% Get the number of steps from A4
d_steps = keynum - 49;
A4 = 440;
freq = A4 * 2^(d_steps/12);

num_harmonics = 10;
amps = 1 ./ (1:num_harmonics).^2;  % 1, 1/2, 1/3, ... 1/10

xx = 0;
for k = 1:num_harmonics
    fk = k*freq;
    % Skip harmonics at or above Nyquist (they would alias)
    if fk >= fs/2
        break
    end

    % Each harmonic gets its own envelope: higher frequency = faster decay
    ee = envelope(dur, fs, fk);
    tt = (0:length(ee)-1)/fs;

    harmonic = amps(k) * real( X*exp(1j*2*pi*fk*tt) );
    xx = xx + harmonic .* ee;
end