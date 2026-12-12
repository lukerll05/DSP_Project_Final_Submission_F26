function play_sound(xx, fs, wav_name)
% PLAY_SOUND Play a signal with soundsc, wait until it finishes, and
% optionally save it as a .wav file
%
% usage: play_sound(xx, fs)
%        play_sound(xx, fs, wav_name)
%
% xx       = the signal (row or column vector)
% fs       = sampling rate in Hz
% wav_name = (optional) file name to save, e.g. 'fugue_raw.wav'
%            the saved copy is normalized to +/-1 so it doesn't clip
%
% soundsc returns immediately, so without the pause() consecutive sections
% would talk over each other (and over a published run). Set
% play_audio = false below to silence everything, e.g. while publishing.

play_audio = true;

if play_audio
    soundsc(xx, fs);
    pause(numel(xx)/fs + 0.3);
end

if nargin >= 3
    audiowrite(wav_name, xx(:)/max(abs(xx(:))), fs);
end
end
