function [xx,tt,xk] = syn_cos(fk, Ak, pk, fs, dur, tstart)
% This an alternate version of `syn_sin.m` 
% which takes the input amplitude and phase components separately. 
% 
% SYN_COS Function to synthesize a sum of cosine waves
%   usage:
%     [xx,tt,xk] = syn_cos(fk, Ak, pk, fs, dur, tstart)
%
%   inputs: 
%     fk = vector of frequencies in Hz (positive, negative, or DC). 
%     Ak = vector of amplitudes. 
%     pk = vector of phases (i.e, φ_k) in RADIANS. 
%     fs = the number of samples per second for the time axis
%     dur = total time duration of the signal
%     tstart = starting time (default is zero, if you make this input optional)
%
%   outputs: 
%     xx = vector of sinusoidal values
%     tt = vector of times, for the time axis
%     xk = vector of component tones (by row)
%
%   Note: fk, Ak, and pk must be the same length.
arguments
  fk (:,1) {mustBeNumeric, mustBeReal, mustBeFinite}; 
  Ak (:,1) {mustBeNumeric, mustBeReal, mustBeFinite}; 
  pk (:,1) {mustBeNumeric, mustBeReal, mustBeFinite}; 
  fs (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  dur (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  tstart (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBeNonnegative} = 0;  
end

assert(numel(Ak) == numel(fk), "amplitude and frequency vector counts differ"); 
assert(numel(pk) == numel(fk), "phase and frequency vector counts differ"); 

Ls = round(dur*fs); % sample length (or num samples). 
tt = tstart + (0 : Ls-1) ./ fs; % exactly `Ls` samples 
xk = Ak .* cos(2*pi*fk.*tt + pk); 
xx = sum(xk, 1); 
end