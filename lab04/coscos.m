function [xx,tt] = coscos( f1, f2, fs, dur )
% COSCOS multiply two sinusoids
%
% usage: [xx,tt] = coscos( f1, f2, fs, dur )
%
% xx = the product cos(2*pi*f1*t) .* cos(2*pi*f2*t)
% tt = the time vector
% f1, f2 = frequencies (Hz)
% fs = sampling rate (Hz)
% dur = duration (s)
%
% Debugging notes (see Q2.m, section 2.4): the original code built the
% second time vector with 0:(1/f2):dur, which has a different length than
% t1, so cos1 .* cos2 failed with a size mismatch. Fixed to use 1/fs.

t1 = 0:(1/fs):dur;
t2 = 0:(1/fs):dur; % <-- was 1/f2
cos1 = cos(2*pi*f1*t1);
cos2 = cos(2*pi*f2*t2);
xx = cos1 .* cos2;
tt = t1;
end
