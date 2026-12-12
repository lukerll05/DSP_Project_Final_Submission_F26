function starts = note_start_times(song_file, fs)
% NOTE_START_TIMES Start time (s) of every note of every voice in a song
%
% usage: starts = note_start_times(song_file, fs)
%
% song_file = .mat file with theVoices, e.g. 'bach_fugue_short.mat'
% fs        = sampling rate in Hz
% starts    = sorted row vector of unique start times in seconds
%
% Uses the same timing math as final_synth.m (120 bpm, 4 pulses per beat).

song = load(song_file);
spp  = round(fs * (60/120) / 4);          % samples per pulse

starts = [];
for v = 1:numel(song.theVoices)
    pulses = song.theVoices(v).startPulses(:)';
    starts = [starts, (pulses - 1) * spp / fs]; %#ok<AGROW>
end
starts = unique(starts);
end
