%{
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!! This file was generated with AI !!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

As of Nov-2026, the current lab-provided `sigAnalyze.p` file is no longer
compatible with modern MATLAB. According to the documentation at:
  https://www.mathworks.com/help/matlab/ref/pcode.html

```The pcode algorithm was redesigned in MATLAB R2007b. If a P-code file was
generated prior to R2007b, then it will not run in R2015b or later. Files
generated in R2007b or later do not run in R2007a or earlier.'''

This file is an AI-generated replacement based on the function documentation
and specifications provided in the instructions handout, which appears to work.
%}

function [Camps, Freqs] = sigAnalyze(xx, fs, numSines, frameDur, overlap)
%SIGANALYZE produce sinusoidal components per frame for a signal
%
% usage: [Camps, Freqs] = sigAnalyze(xx, fs, numSines, frameDur, overlap)
%
% xx       = input signal vector
% fs       = sampling rate (samples per sec)
% numSines = # of sinusoids to find (only the positive freqs are counted)
% frameDur = duration of each frame in secs.
% overlap  = frame overlap in secs. (must be less than frameDur)
% Camps    = array of complex amps (number of frames by numSines)
% Freqs    = array of freqs, one for each complex amp

if overlap >= frameDur
  error('overlap must be strictly less than frameDur.');
end

xx = xx(:).';                      % Ensure row vector
L = round(frameDur * fs);          % Samples per frame
step = round((frameDur - overlap) * fs); % Hop size in samples
N = length(xx);

% Number of complete frames (matches overlap50 framing logic in Section 3.2)
numFrames = floor((N - L) / step) + 1;
if numFrames < 1
  error('Input signal xx is shorter than one frame duration.');
end

% Zero-padded FFT size for accurate frequency peak estimation
Nfft = 2^nextpow2(max(8 * L, 2048));
halfBins = floor(Nfft / 2) + 1;
freqAxis = (0:halfBins-1) * (fs / Nfft);

Camps = zeros(numFrames, numSines);
Freqs = zeros(numFrames, numSines);

for j = 1:numFrames
  n1 = (j - 1) * step + 1;
  n2 = n1 + L - 1;
  frame = xx(n1:n2);

  % Compute single-sided FFT
  X = fft(frame, Nfft);
  Xhalf = X(1:halfBins);
  mag = abs(Xhalf);

  % Find local maxima so adjacent bins of the same lobe aren't picked twice
  isPeak = [false, (mag(2:end-1) >= mag(1:end-2)) & (mag(2:end-1) > mag(3:end)), false];
  peakIdx = find(isPeak);

  if isempty(peakIdx)
    [~, sortOrder] = sort(mag, 'descend');
    chosenIdx = sortOrder(1:min(numSines, length(sortOrder)));
  else
    [~, sortOrder] = sort(mag(peakIdx), 'descend');
    kKeep = min(numSines, length(peakIdx));
    chosenIdx = peakIdx(sortOrder(1:kKeep));
  end

  % Extract frequencies and complex amplitudes (scaled for cosine synthesis)
  for n = 1:length(chosenIdx)
    idx = chosenIdx(n);
    Freqs(j, n) = freqAxis(idx);
    if idx == 1 || (rem(Nfft, 2) == 0 && idx == halfBins)
      Camps(j, n) = Xhalf(idx) / L;
    else
      Camps(j, n) = 2 * Xhalf(idx) / L;
    end
  end
end
end
