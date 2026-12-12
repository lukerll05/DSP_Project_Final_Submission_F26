function [xx, fs] = play_scale
% PLAY_SCALE Synthesize the C major scale (middle C up to the next C)
%
% usage: [xx, fs] = play_scale
%
% xx = the scale as a row vector of samples
% fs = the sampling rate (Hz)
%
% The sound is NOT played in here, so callers (Q3.m sections 3.2 and 3.3)
% decide when to play it.

scale.keys = [ 40 42 44 45 47 49 51 52 ];
%--- NOTES: C D E F G A B C
% key #40 is middle-C
scale.durations = 0.25 * ones(1,length(scale.keys));
fs = 11025; %-- or 8000 Hz
xx = zeros(1, sum(scale.durations)*fs+length(scale.keys) );
n1 = 1;
for kk = 1:length(scale.keys)
    keynum = scale.keys(kk);
    tone = key2note(1, keynum, scale.durations(kk), fs); % generate the note
    n2 = n1 + length(tone) - 1;
    xx(n1:n2) = xx(n1:n2) + tone; %<=== Insert the note
    n1 = n2 + 1;
end
end
