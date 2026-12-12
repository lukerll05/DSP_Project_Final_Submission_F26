%% Lab 4 - Question 2 - Tate Abercrombie

%% 2 Pre-Lab
% The signals will be played through a loudspeaker, so the digital samples
% need to be converted to a voltage waveform

%% 2.1 Theory of Sampling
% Synthesized music must be transformed into a real voltage waveform
% x(t)  ==>  x[n] = x(n*T_s)  ==>  y(t)
% sampling rate f_s = 1/T_s

% sampling theorem says { f_s > 2*f_max } for the reconstructed signal to
% be equal to the input signal

%% 2.2 D to A Conversion
% We will assume the computer's sound system is a perfect DA/AD converter
% The sampling rate should correspond to the DA hardware being used
% soundsc(xx, fs) will play sounds
% f_s can be 11025 or 8000 samples/sec

%% 2.2a)

% Wave params
fs = 11025; L =0.5;
A1 = 100; w1 = 2*pi*800; phi1 = -pi/3;

% Create the signal & play it
x1 = syn_sin(fs, L, A1, w1, phi1);
play_sound(x1, fs);

%% 2.2b)
% Wave params
fs = 11025; L = 0.8;
A2 = 80; w2 = 2*pi*1200; phi2 = pi/4;
x2 = syn_sin(fs, L, A2, w2, phi2);
play_sound(x2, fs);

% This signal is longer with a higher pitch

%% 2.2c)
% Wave params
fs = 11025;
x1 = syn_sin(fs, 0.5, 100, 2*pi*800, -pi/3);
x2 = syn_sin(fs, 0.8, 80, 2*pi*1200, pi/4);

% Concatenate the two signals with a delay of 0.1 sec
% N samples = 0.1 sec * fs samples/sec
N = round(0.1 * fs);
xx = [x1, zeros(1,N), x2];
play_sound(xx, fs);

%% 2.2d)
% Wave params
fs = 11025;
x1 = syn_sin(fs, 0.5, 100, 2*pi*800, -pi/3);
x2 = syn_sin(fs, 0.8, 80, 2*pi*1200, pi/4);
N = round(0.1 * fs);
xx = [x1, zeros(1,N), x2];

% Plot the concatenated signal
tt = (1/11025)*(1:length(xx));
plot( tt, xx );
title("Concatenated Signal");
xlabel("Time (s)");
ylabel("Amplitude");

%% 2.2e)
% Wave params
fs = 11025;
x1 = syn_sin(fs, 0.5, 100, 2*pi*800, -pi/3);
x2 = syn_sin(fs, 0.8, 80, 2*pi*1200, pi/4);
N = round(0.1 * fs);
xx = [x1, zeros(1,N), x2];

fs = 22050;
play_sound(xx, fs);

% Using a higher sampling rate, the pitch is higher and the duration is
% shorter. This is because the samples per second that the D-A expects is
% twice as high as we previously had. It will use more of our samples in a
% second, which squashes the entire signal over time, resulting in a higher
% pitch and shorter duration.

%% 2.3 Structures in Matlab
% Run this program
clear x
x.Amp = 7;
x.phase = -pi/2;
x.freq = 100;
x.fs = 11025
x.timeInterval = 0:(1/x.fs):0.05;
x.values = x.Amp*cos(2*pi*(x.freq)*(x.timeInterval) + x.phase);
x.name = 'My Signal';
x %---- echo the contents of the structure "x"
plot( x.timeInterval, x.values )
title( x.name )
xlabel("Time (s)");
ylabel("Amplitude");

%% 2.4 Debugging Skills
% Find the error(s) in coscos.m with the debugger
% dbstop if error, look at the vectors, check sizes with size() or whos

% The second time vector used 1/f2 instead of 1/fs, so the sizes differ
fs = 20; dur = 1; f2 = 3;
t1 = 0:(1/fs):dur;
t2 = 0:(1/f2):dur;
size(t1)
size(t2)

% This is the error the debugger stops on
try
    bad = cos(2*pi*2*t1) .* cos(2*pi*f2*t2);
catch err
    disp(err.message)
end

% Fixed coscos.m
[xn,tn] = coscos(2,3,20,1);

plot(tn, xn)
title("coscos(2, 3, 20, 1)");
xlabel("Time (s)");
ylabel("Amplitude");

%% 2.5 Piano Keyboard
% Each octave has 12 notes, the ratio between notes is 2^(1/12)
% A4 is key 49 = 440 Hz, middle C is key 40
% f = 440 * 2^((key - 49)/12)

middle_c = 440 * 2^((40-49)/12)
e_flat = 440 * 2^((43-49)/12)

% G is about 1.5 times C but not exactly (well-tempered)
fifth = (440 * 2^((47-49)/12)) / middle_c
