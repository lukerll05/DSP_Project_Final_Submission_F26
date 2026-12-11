function [win,tt] = hamwin( T, fs )
% Like `triwin.m`, but using the Hamming window. See: 
%   https://dspfirst.gatech.edu/chapters/03spect/labs/lab04a/lab04a.pdf
%
% HAMWIN make a Hamming window
%   T is the FULL duration of the window (cf. `triwin`)
%   fs = sampling rate
%   win = values of the window at the times in the tt vector
% 
% Refer to Table 10.1 in the textbook. In terms of samples `n`, 
%   ham(n) = 0.54 - 0.46cos(2πn / (M-1)). 
% where 0 ≤ n ≤ M-1 and M is the window/filter length. 
arguments
  T (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  fs (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
end

Lw = round(T*fs); % window length
tt = (0 : Lw-1) / fs; 
win = 0.54 - 0.46*cospi(2*tt / (Lw-1)); 
end