function yseg = overlap50( yy, T, fs )
% Code template from §3.2 of: 
%   https://dspfirst.gatech.edu/chapters/03spect/labs/lab04a/lab04a.pdf
%
% OVERLAP50 Fill matrix columns with signal segments overlapped by 50%
%   yy = (long) input signal
%   T, so that 2T = duration of the window
%   fs = sampling rate
%   yseg = matrix containing segmented signal
%
L = round(fs*T); 
L2 = round(fs*T*2);
Ly = length(yy);
n1 = 1; 
n2 = L2;
k = 1;
while n2 <= Ly
  ychop = yy(n1:n2);
  yseg(:,k) = ychop(:); %--make sure it's a column
  k = k + 1;
  n1 = n1 + L; 
  n2 = n2 + L;
end

