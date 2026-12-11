function [win,tt] = triwin( T, fs )
% Function spec/signature/doc from §3.1 of: 
%   https://dspfirst.gatech.edu/chapters/03spect/labs/lab04a/lab04a.pdf
%
% TRIWIN make a triangular window
%   T, so that 2T = duration of the window
%   fs = sampling rate
%   win = values of the window at the times in the tt vector
arguments
  T (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  fs (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
end

Lw = round(2*T*fs); 
tt = (0 : Lw-1) / fs; 
win = zeros(size(tt)); 
condleft = isbetween(tt, 0, T, "openright"); 
condright = isbetween(tt, T, 2*T, "closed"); 
win(condleft) = tt(condleft) ./ T; 
win(condright) = 2 - tt(condright) ./ T; 
end