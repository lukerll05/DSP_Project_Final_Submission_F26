Lab 04 - Music Synthesis - Tate Abercrombie

Each file covers one section of the lab guide:

  Q1.m  1 Introduction       (summary only)
  Q2.m  2 Pre-Lab            2.1 - 2.5
  Q3.m  3 Warm-up            3.1 - 3.3
  Q4.m  4 Lab Exercise       4.1 - 4.5.6 (final synth demos are 4.5.1 - 4.5.6)

Every subsection is runnable on its own, and plays/demos what the guide asks for.
Each %% section in a Q file sets up everything it needs, so any one section
can be run alone with "Run Section" (or the whole file can be run/published).
Sections with nothing to run just summarize the pdf.
Lettered parts (2.2a, 3.3b, ...) and extra figures (4.4, 4.5.1) are their own
sections too, with the same number in the title.

4.5 final synth demos (Q4.m), each one uses a more advanced note builder
  4.5.1 key2note   pure sinusoid (also the 4d plots and 4e spectrogram)
  4.5.2 key3note   + envelope
  4.5.3 key4note   + 5 harmonics
  4.5.4 key5note   10 harmonics, each with its own decay
  4.5.5 key6note   + detuned strings (also 44100 Hz and reverb)
All of them call final_synth(note_builder, fs), which uses bach_fugue_short.mat.


Helper files (functions, in this same folder)
  syn_sin.m, coscos.m, key2note.m ... key7note.m, envelope.m,
  play_scale.m, final_synth.m, play_sound.m, add_reverb.m,
  show_spectrogram.m, mag_spectrum.m, note_start_times.m
Data: bach_fugue.mat, bach_fugue_short.mat

Notes
  - play_sound.m plays a signal, waits for it to finish and can save a .wav.
    Set play_audio = false at the top of it to silence everything.
  - final_synth(@key2note, fs, "bach_fugue_short.mat") uses the short song.
  - show_spectrogram.m uses specgram or spectrogram if they exist, otherwise
    base matlab (3.3c always uses base matlab since I don't have plotspec).
  - Q4.m writes the .wav files into the current folder.