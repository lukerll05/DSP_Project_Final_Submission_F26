function mm = final_synth(note_builder, fs, song_file)
% FINAL_SYNTH Synthesize the whole fugue with a given note builder
%
% usage: mm = final_synth(note_builder, fs)
%        mm = final_synth(note_builder, fs, song_file)
%
% mm           = the synthesized song, a row vector of samples
% note_builder = function handle with the form
%                xx = note_builder(X, keynum, dur, fs)
%                e.g. @key2note, @key3note, ..., @key7note
% fs           = sampling rate in Hz
% song_file    = (optional) .mat file with the voices,
%                default 'bach_fugue.mat' (the whole piece)
%                use 'bach_fugue_short.mat' for quick debugging

if nargin < 3
    song_file = 'bach_fugue_short.mat';
end

%% 1) Load the note data in
song = load(song_file);
theVoices = song.theVoices;

%% 2) Set up our song parameters
bpm = 120; % beats per minute
beats_per_second = bpm/60;
seconds_per_beat = 1/beats_per_second;
ppq = 4; % pulse per quarter note
seconds_per_pulse = seconds_per_beat / ppq;
samples_per_pulse = seconds_per_pulse*fs;
spp = round(samples_per_pulse);
% Note on rounding:
% Samples per pulse must be an int. As long as this is consistent,
% our pulse length will be fine and our timings will not get off track
base_amplitude = 1/length(theVoices);

%% 3) Build the music
mm = zeros(1, length(theVoices(1).durations));

% For each voice,
for vi = 1:1:length(theVoices)
    voice = theVoices(vi);
    % For each note,
    for ni = 1:1:length(voice.startPulses)
        % Note attributes
        pulse_duration = voice.durations(ni); % duration in pulses
        start_pulse = voice.startPulses(ni); % int pulse
        note_number = voice.noteNumbers(ni); % int note

        % Get the note
        X = base_amplitude;
        seconds_duration = pulse_duration * spp / fs;
        note = note_builder(X, note_number, seconds_duration, fs);
        % Ensure there's space for the note
        first_index = start_pulse*spp-spp+1; % top of the pulse
        index_length =  length(note); % total length
        last_index = first_index + index_length - 1; % exact length
        additional_indeces = last_index - length(mm);
        mm = [mm, zeros(1, additional_indeces)];

        % Add it to the signal
        mm(first_index:last_index) = mm(first_index:last_index) + note;

    end
end
end
