function [xx,tt,xk] = syn_sin(fk, Xk, fs, dur, tstart)
% Function spec/signature/doc (slightly modified) from §4.2 of: 
%   https://dspfirst.gatech.edu/chapters/02sines/labs/MultipathLab/MultipathLab.pdf
% 
% SYN_SIN Function to synthesize a sum of cosine waves
%   usage:
%     [xx,tt,xk] = syn_sin(fk, Xk, fs, dur, tstart)
%
%   inputs: 
%     fk = vector of frequencies in Hz (positive, negative, or DC). 
%     Xk = vector of complex amplitudes [i.e., Xk = Ak*exp(j*φk)]
%     fs = the number of samples per second for the time axis
%     dur = total time duration of the signal
%     tstart = starting time (default is zero, if you make this input optional)
%
%   outputs: 
%     xx = vector of synthesized sinusoidal values
%     tt = vector of times, for the time axis
%     xk = vector of component tones (by row)
%
%   Note: fk, Ak, and pk must be the same length.
arguments
  fk (:,1) {mustBeNumeric, mustBeReal, mustBeFinite}; 
  Xk (:,1) {mustBeNumeric, mustBeFinite}; 
  fs (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  dur (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBePositive}; 
  tstart (1,1) {mustBeNumeric, mustBeReal, mustBeFinite, mustBeNonnegative} = 0;  
end

assert(numel(Xk) == numel(fk), "amplitude and frequency vector counts differ"); 

Ak = abs(Xk); 
pk = angle(Xk); 
% delegate to the other version that uses the cosine formula
[xx, tt, xk] = syn_cos(fk, Ak, pk, fs, dur, tstart); 
end