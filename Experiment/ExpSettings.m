global Visual const;

%% Visual settings
Visual.resX= 1920; % Screen resolution, X-axis
Visual.resY= 1080; % Screen resolution, Y-axis
Visual.width= 53; % physical width of monitor (in cm)
Visual.dist= 82; % phyiscal distance between eye and monitor (in cm)
Visual.deg_per_pix= (2*atan(Visual.width/2/Visual.dist) * 180/pi)/Visual.resX;
Visual.frameRate= 240; % frame rate of monitor (saved to edf file)
Visual.FGC= [0 0 0]; % stimuli colour
Visual.BGC= [255 255 255]; % background colour
Visual.InstrTextSize= 32;
Visual.Pix_per_Letter= 18; % letter width in pixels
Visual.FontSize= 18; % 18pt: 14ppl; 16pt: 13ppl; 14pt: 11ppl
Visual.TextSpacing= 2; % text spacing between lines (multi-line only)
Visual.LetterHeight= 29; % letter height in pixels  (multi-line only)
Visual.Font= 'Consolas'; %'Courier New';
Visual.offsetX= 300; % X offset of the text
Visual.offsetY= 500; % Y offset of the text
Visual.sentPos= [Visual.offsetX Visual.offsetY]; % sentence position
Visual.GazeBoxSize=50; % size of gaze box in pixels
Visual.gazeBoxDisplayTime= 7; % how many s to wait to trigger gaze box
Visual.gazeBoxDur= 100; % how many ms the eye needs to stay on the gaze box before triggering it

%% Experiment settings:
const.TrialTimeout= 30; % automatically terminates trial after x seconds
const.Maxtrials= 92; % number of experimental trials 
%const.soundDur= 0.06; % min duration between playing 2 sounds (in seconds)
%const.repetitons=1; % how many times to play sounds
%const.sound_onset= 120; % sound onset (relative to fixation onset), in ms
%const.sound_latency= 8; % physical sound latency, in ms
% 25 ms avg. delay measured with BBTK, with 1ms jitter
%const.num_novels= 100; 
%const.audio_wait= (const.sound_onset - const.sample_delay -const.sound_latency); 

const.expName = 'WDLEN'; % used for saving edf data (keep at <= 5 letters)
const.caltype= 'HV9'; % calibration type; use 'HV9' for 9-point grid and 'H3' for three-point calibration
const.saccvelthresh = 30; % degrees per second, saccade velocity threshold; don't change
const.saccaccthresh = 8000; % degrees per second, saccade acceleration threshold; don't change