function ee = envelope(dur, fs, freq)
% ENVELOPE Produce an amplitude envelope for a piano-like note or partial
%
% usage: ee = envelope( dur, fs )
%        ee = envelope( dur, fs, freq )
% ee   = the output envelope (attack + decay/sustain + release)
% dur  = the duration (in seconds) of the output note's sustain phase
% fs   = the sampling rate (Hz)
% freq = (optional) frequency in Hz of the partial this envelope is for.
%        Higher frequencies decay faster. Defaults to middle C (261.6 Hz),
%        which gives a 2 second decay time constant.
%
% Values chosen to approximate a real acoustic piano:
%   attack 3 ms   - felt hammer contact is a few ms; sharp but click-free
%   tau 2 s @ C4  - T60 ~ 14 s, close to a mid-register piano string
%   exponent 1.0  - decay rate ~ proportional to frequency, so the tone
%                   darkens after the strike like a real string
%   release 80 ms - dampers kill the string in a few hundred ms (T60 ~0.55 s)

sustain_samples = round(dur*fs);

% Frequency-dependent decay time constant (seconds)
f_ref = 261.6;                 % reference frequency (middle C)
if nargin < 3 || isempty(freq)
    freq = f_ref;
end
tau = 2 * (f_ref/freq)^1.0;    % 2 s at f_ref, shorter above, longer below
tau = min(10, max(0.05, tau)); % keep within a sane range

ee = [];

% Attack (3 ms hammer strike)
a_length = round(fs*0.003);
peak_point = 1;
attack = linspace(0, peak_point, a_length);
ee = [ee, attack];

% Decay/sustain for the duration of the note
dtt = 0:1:sustain_samples;
decay_period_samples = tau*fs;
decay = peak_point.*exp(-dtt./decay_period_samples);
ee = [ee, decay];

% Sustain and decay on pianos are the same exponential decay

% Release (80-1500ms), appended after the sustain phase
decay_period_seconds = 0.08;
decay_period_samples = round(decay_period_seconds*fs);
% release for 7 time constants (~60 dB down, effectively silent)
dtt = 0:1:round(7*decay_period_samples);
release_point = ee(end);
release = release_point*exp(-dtt./decay_period_samples);
ee = [ee, release];