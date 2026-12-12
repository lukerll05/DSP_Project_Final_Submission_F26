%% Lab 4 - Question 3 - Tate Abercrombie

%% 3 Warm-up
% 3.1, 3.2 and 3.3 would take instructor verification during the lab

%% 3.1 Note Frequency Function

% Fill out key2note.m

A = key2note(0.01, 49, 0.5);
play_sound(A, 11025);

% A4 is 440 Hz, so the period is about 2.27 ms
plot((0:55)/11025, A(1:56))
title("key2note: A4 (key 49)");
xlabel("Time (s)");
ylabel("Amplitude");

%% 3.2 Synthesize a Scale

[xx, fs] = play_scale();
play_sound(xx, fs);

%% 3.3 Spectrogram: Two M-files
% Display the spectrogram of the scale from 3.2

%% 3.3a) Generate the signal for the scale
[xx, fs] = play_scale();
duration = length(xx)/fs

%% 3.3b) Create a spectrogram
[xx, fs] = play_scale();

show_spectrogram(xx, fs, 512);
title("Spectrogram of the C Major Scale");

% A is 440Hz, the 6th note, and it happens at 1.4 seconds on the spectrogram

%% 3.3c) Use an alternative spectrogram function
% I can't get the toolbox for this
% plotspec(xx, fs)
% 'fft' uses a short time fft in base matlab instead
[xx, fs] = play_scale();

show_spectrogram(xx, fs, 512, 'fft');
ylim([0 600]);
grid on;
title("Spectrogram of the C Major Scale (base MATLAB)");

% Each note is one horizontal line at its frequency, and it goes up every
% 0.25 sec: C 261.6, D 293.7, E 329.6, F 349.2, G 392, A 440, B 493.9, C 523.3
% The grid lets us read the frequencies off
