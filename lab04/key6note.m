function xx = key6note(X, keynum, dur, fs)
% KEY6NOTE Produce a piano-like waveform corresponding to a
% given piano key number, built from 10 harmonics with
% frequency-dependent envelopes and slightly detuned "strings"
% (like the 2-3 strings per key on a real piano)
%
% usage: xx = key6note(X, keynum, dur, fs)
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
amps = 1 ./ (1:num_harmonics).^2;   % harmonic rolloff (try .^1.5 for brighter)

% Detuning of each string in cents (100 cents = 1 semitone).
% About 1 cent = 0.25 Hz at A4, so +/-1.2 cents gives a slow beating shimmer.
detune_cents = [-1.2, 0, 1.2];
detune_ratios = 2 .^ (detune_cents/1200);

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

    % Sum the detuned strings for this harmonic, then average them
    strings = 0;
    for r = detune_ratios
        strings = strings + real( X*exp(1j*2*pi*fk*r*tt) );
    end
    strings = strings / numel(detune_ratios);

    xx = xx + amps(k) * strings .* ee;
end