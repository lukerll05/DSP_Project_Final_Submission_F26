function mm_rev = add_reverb(mm, fs)
% ADD_REVERB Simulate a room by convolving with an exponentially decaying
% noise impulse response
%
% usage: mm_rev = add_reverb(mm, fs)
%
% mm = dry signal (row vector)
% fs = sampling rate in Hz
% mm_rev = signal with reverb, longer than mm by the length of the tail

rt60 = 1.5;                               % decay time to -60 dB (seconds)
wet  = 0.3;                               % mix: 0 = dry, 1 = all reverb
n    = round(rt60*fs);

rng(0);                                   % fixed seed so the reverb is reproducible
ir   = randn(1,n) .* exp(-6.9*(0:n-1)/fs/rt60);
ir   = ir / norm(ir);                     % keep the wet level comparable to dry

dry    = [mm, zeros(1,n-1)];              % pad so the tail isn't cut off
mm_rev = (1-wet)*dry + wet*fftfilt(ir, dry);
end
