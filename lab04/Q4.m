%% Lab 4 - Question 4 - Tate Abercrombie

%% 4 Lab Exercise: Synthesis of Musical Notes

% (a) Determine a sampling frequency that will be used to play out the sound through the D-to-A system of
%     the computer. This will dictate the time Ts between samples of the sinusoids.
%     -> fs is the second argument of final_synth, see 4.5

% (b) Determine the total time duration needed for each note, and also determine the frequency (in hertz)
%     for each note (see Fig. 2 and the discussion of the well-tempered scale in the warm-up.) A data
%     file called bach fugue.mat is provided with this information stored in MATLAB structures; this
%     contains the portion of the piece needed for this lab. A second file called bach fugue short.mat
%     has the same information for the first few measures of the piece; you may find this useful for initial
%     debugging.
%     -> see 4.3

% (c) Synthesize the waveform as a combination of sinusoids, and play it out through the computer's built-in
%     speaker or headphones using soundsc().
%     -> see 4.5.1

% (d) Make a plot of a few periods of two or three of the sinusoids to illustrate that you have the correct
%     frequency (or period) for each note.
%     -> see 4.5.1

% (e) Include a spectrogram image of a portion of your synthesized music, probably about 1 or 2 secs,
%     so that you can illustrate the fact that you have all the different notes. This piece has many
%     sixteenth notes, so a window length of 512 might be the best choice for specgram().
%     -> see 4.5.1

%% 4.1 Spectrogram of the Music
% Musical notation is a time-frequency representation of the song
% The spectrogram computes one from the signal itself
% specgram() or plotspec(), see show_spectrogram.m
% musicgui.m is a GUI that shows the spectrogram with the notation (not used)

%% 4.2 Fugue #2 for the Well-Tempered Clavier
% We must synthesize the entire portion of the fugue given in
% bach_fugue.mat using sinusoids at 11025 samples/sec
% (a lower rate could be used if memory is limited)

%% 4.3 Data File for Notes

% bach_fugue.mat has the note number and duration data for the Fugue piece.

% Load the binary file in
load bach_fugue.mat;

whos theVoices

num_melodies = length(theVoices)

% Each struct has this data
% theVoices(i).noteNumbers = [ # # # # ... ] % Key Number
% theVoices(i).startPulses = [ # # # # ... ] % Starting Pulse
% theVoices(i).durations = [ # # # # ... ] % Duration in Pulses

% The value of voices(i).noteNumbers(j) is a single note's key number.
% There are four pulses per quarter note
% The start pulse and pulse duration are given in the struct

% C means "common time" meaning there are 4 beats
% per measure and a quarter note is one beat

% Example from the lab: the C in the first measure
theVoices(1).noteNumbers(6)
theVoices(1).durations(6)
theVoices(1).startPulses(6)

%% 4.3.1 Timing
% The bpm is a global parameter that relates the pulses to time
% (final_synth.m uses bpm = 120)
bpm = 120;

% A sequencer is software that lets musicians modify and playback notes.
% The timing resolution of a sequencer is pulses per quarter note.
% We will be using PPQ = 4 per quarter note

beats_per_second = bpm/60;
seconds_per_beat = 1/beats_per_second;
seconds_per_pulse = seconds_per_beat / 4

% We can indicate note length with numbers
% 1 = whole note
% 2 = half note
% 4 = quarter note
% 8 = eighth note
% 16 = sixteenth note
% 12 = single triplet
% 0.5 = two whole notes

% Short pauses between notes sound more natural, an envelope can do this too

%% 4.4 Musical Tweaks
% Pure sinusoids sound artificial, so we add some tweaks
% Envelope E(t) so the note fades in and out: x(t) = E(t) cos(2*pi*f*t + phi)
% ADSR: attack, delay, sustain, release (envelope.m)
% Harmonics, with smaller amplitudes than the fundamental
% Too many harmonics can go over fs/2 and alias, so they are skipped
% Other things: relative timing, rests, relative amplitudes

%% 4.4 Musical Tweaks: ADSR envelope
fs = 11025;
dur = 0.5;          % sustain portion of the note (s)
f_demo = 12;        % lowered so the cycles are visible
ee = envelope(dur, fs);
te = (0:length(ee)-1)/fs;
note = cos(2*pi*f_demo*te) .* ee;

a_end = 0.003;      % attack length used in envelope.m
r_beg = a_end + dur;

figure
subplot(2,1,1);
plot(te, ee, "LineWidth", 3); hold on;
xline(a_end, "--", "Attack ends");
xline(r_beg, "--", "Release (note off)");
xlabel("Time (s)"); ylabel("Amplitude");
title("ADSR envelope (envelope.m): 3 ms attack, exponential decay, 80 ms release");
xlim([0 te(end)]); ylim([0 1.1]); grid on;

subplot(2,1,2);
plot(te, note, "LineWidth", 3); hold on;
plot(te, ee, "r--", "LineWidth", 2);
plot(te, -ee, "r--", "LineWidth", 2);
xline(r_beg, "--", "Release (note off)");
xlabel("Time (s)"); ylabel("Amplitude");
title("key3note: sinusoid multiplied by the envelope (f lowered to 12 Hz)");
legend("Note", "Envelope", "Location", "northeast");
xlim([0 te(end)]); ylim([-1.1 1.1]); grid on;

%% 4.4 Musical Tweaks: harmonics
fs = 44100;         % high rate so no harmonics are cut off by Nyquist
key = 40;           % C4
f0 = 440 * 2^((key-49)/12);
% first 50 ms only, the higher harmonics of key5note decay quickly
first = round(0.05*fs);

figure
subplot(2,1,1);
x = key4note(1, key, 1, fs);
[f, mag] = mag_spectrum(x(1:first), fs);
plot(f, mag / max(mag), "LineWidth", 1); hold on;
stem((1:5)*f0, [1 1/2 1/3 1/4 1/5], "r", "filled", "LineStyle", "none");
xlim([0 12*f0]); ylim([0 1.1]); grid on;
xlabel("Frequency (Hz)"); ylabel("Normalized magnitude");
title(sprintf("key4note: C4, f_0 = %.1f Hz, 5 harmonics with amplitudes 1/k", f0));
legend("Measured spectrum", "Designed amplitude (1/k)");

subplot(2,1,2);
x = key5note(1, key, 1, fs);
[f, mag] = mag_spectrum(x(1:first), fs);
plot(f, mag / max(mag), "LineWidth", 1); hold on;
stem((1:10)*f0, 1./(1:10).^2, "r", "filled", "LineStyle", "none");
xlim([0 12*f0]); ylim([0 1.1]); grid on;
xlabel("Frequency (Hz)"); ylabel("Normalized magnitude");
title("key5note: 10 harmonics with amplitudes 1/k^2");
legend("Measured spectrum", "Designed amplitude (1/k^2)");

%% 4.4 Musical Tweaks: harmonic decay
% key5note instead of key6note, the detuned strings of key6note beat
% against each other and would mix into the decay curves
fs = 44100;
key = 40;
f0 = 440 * 2^((key-49)/12);
x = key5note(1, key, 3, fs);

win_len = round(0.1*fs);        % 100 ms analysis window
times = [0 0.25 0.5 1 2];       % window start times (s)
colors = parula(numel(times)+1);

figure
ref = [];
for i = 1:numel(times)
    i0 = round(times(i)*fs) + 1;
    seg = x(i0 : i0+win_len-1);
    [f, mag] = mag_spectrum(seg, fs);
    if isempty(ref), ref = max(mag); end   % normalize to the first window's peak
    plot(f, 20*log10(mag/ref + 1e-12), "Color", colors(i,:), "LineWidth", 1.3); hold on;
end
xlim([0 11*f0]); ylim([-90 5]); grid on;
xticks((1:10)*f0); xticklabels(compose("%d", round((1:10)*f0)));
xlabel("Frequency (Hz)  [ticks at harmonics k \cdot f_0]");
ylabel("Magnitude (dB, relative to the first window's peak)");
title("key5note: C4 spectrum over time, higher harmonics decay faster");
legend(compose("t = %.2f s", times), "Location", "northeast");

%% 4.5 Programming Tips
% Each version of the note builder has the same form
% xx = key#note(X, keynum, dur, fs), so final_synth.m can use any of them
% Chords are made by adding the signal vectors of the notes
% final_synth(note_builder, fs) adds up every note of every voice
% It loads bach_fugue.mat by default,
% final_synth(note_builder, fs, "bach_fugue_short.mat") is for debugging
% play_sound(xx, fs, "name.wav") plays the song and saves a wav file
% Each version below adds one thing to the one before it:
%   4.5.1 key2note: pure sinusoid
%   4.5.2 key3note: + envelope
%   4.5.3 key4note: + 5 harmonics
%   4.5.4 key5note: 10 harmonics, each with its own decay
%   4.5.5 key6note: + detuned strings, 44100 Hz, reverb
%   4.5.6 key7note: + inharmonicity, two stage decay, hammer noise

% Sound evaluation criteria
% Poor: no bass notes, or treble and bass not synchronized, many wrong notes
% OK: basic sinusoidal synthesis, including the bass, with only a few errors
% Good: bass and treble in sync, few errors, one or two special features
% Excellent: enjoyable sound, good use of extra features

%% 4.5.1 key2note: pure sinusoids [LISTEN]
fs = 11025;
mm = final_synth(@key2note, fs);
play_sound(mm, fs, "fugue_raw.wav");

%% 4.5.1 key2note: waveform of the song (4d)
% first measures only (bach_fugue_short.mat) so the plot is readable
fs = 11025;
mm = final_synth(@key2note, fs, "bach_fugue_short.mat");
mm = mm / max(abs(mm));
t = (0:length(mm)-1)/fs;
note_starts = note_start_times("bach_fugue_short.mat", fs);

figure("Position", [100 100 1200 400]);
plot(t, mm); hold on;
xline(note_starts, "k-", "LineWidth", 2);     % solid line at each note start
xlabel("Time (s)"); ylabel("Amplitude");
title("key2note: Fugue built from pure sinusoids (actual frequencies)");
xlim([0 t(end)]); grid on;

%% 4.5.1 key2note: a few periods of three notes (4d)
fs = 11025;
mm = final_synth(@key2note, fs, "bach_fugue_short.mat");
mm = mm / max(abs(mm));
t = (0:length(mm)-1)/fs;

% start time (s), piano key number
zooms = [0.30 52;
         0.80 47;
         4.02 43];
note_names = ["C5", "G4", "D#4"];

figure("Position", [100 100 1200 700]);
for i = 1:size(zooms, 1)
    subplot(size(zooms, 1), 1, i);
    plot(t, mm, "LineWidth", 3);
    fk = 440 * 2^((zooms(i,2)-49)/12);
    xlim(zooms(i,1) + [0 0.008]); ylim([-0.6 0.6]); grid on;
    xlabel("Time (s)"); ylabel("Amplitude");
    title(sprintf("t = %.2f s: key %d (%s), f = %.1f Hz, period = %.2f ms", ...
        zooms(i,1), zooms(i,2), note_names(i), fk, 1000/fk));
end

%% 4.5.1 key2note: transposed down for visibility (4d)
% every note down 5 octaves (f / 32) so individual cycles are visible
% timing, note lengths and relative pitch are unchanged
fs = 11025;
octaves_down = 5;
slow_builder = @(X, keynum, dur, fs_) key2note(X, keynum - 12*octaves_down, dur, fs_);
mm_slow = final_synth(slow_builder, fs, "bach_fugue_short.mat");
mm_slow = mm_slow / max(abs(mm_slow));
t_slow = (0:length(mm_slow)-1)/fs;
note_starts = note_start_times("bach_fugue_short.mat", fs);

figure("Position", [100 100 1600 450]);
plot(t_slow, mm_slow, "LineWidth", 2); hold on;
xline(note_starts, "k-", "LineWidth", 2);
xlabel("Time (s)"); ylabel("Amplitude");
title(sprintf("key2note: Fugue transposed down %d octaves (f / %d) for visibility", ...
    octaves_down, 2^octaves_down));
xlim([0 t_slow(end)]); ylim([-1.1 1.1]); grid on;

%% 4.5.1 key2note: spectrogram (4e)
% first 2 seconds, zoomed in on the notes
fs = 11025;
mm = final_synth(@key2note, fs);

show_spectrogram(mm, fs, 512);
xlim([0 2]); ylim([0 1500]);
title("Spectrogram of the Fugue (key2note), first 2 seconds");

%% 4.5.2 key3note: envelope [LISTEN]
fs = 11025;
mm = final_synth(@key3note, fs);
play_sound(mm, fs, "fugue_envelope.wav");

%% 4.5.3 key4note: 5 harmonics [LISTEN]
fs = 11025;
mm = final_synth(@key4note, fs);
play_sound(mm, fs, "fugue_harmonics_5.wav");

%% 4.5.4 key5note: 10 harmonics with their own decay [LISTEN]
fs = 11025;
mm = final_synth(@key5note, fs);
play_sound(mm, fs, "fugue_harmonics.wav");

%% 4.5.5 key6note: detuned strings [LISTEN]
fs = 11025;
mm = final_synth(@key6note, fs);
play_sound(mm, fs, "fugue_detuning.wav");

%% 4.5.5 key6note: higher sample rate [LISTEN]
% at 11025 Hz Nyquist is about 5.5 kHz so the upper harmonics of the
% higher notes were dropped, at 44100 Hz all 10 harmonics are kept
fs = 44100;
mm = final_synth(@key6note, fs);
play_sound(mm, fs, "fugue_sample_rate.wav");

%% 4.5.5 key6note: higher sample rate with reverb [LISTEN]
fs = 44100;
mm = final_synth(@key6note, fs);
mm_rev = add_reverb(mm, fs);
play_sound(mm_rev, fs, "fugue_reverb.wav");