let audioContext;

export const setDefaultAudioContext = () => {
  audioContext = new AudioContext();
  console.log('[audiodbg] Created new AudioContext', {
    state: audioContext.state,
    sampleRate: audioContext.sampleRate,
    destination: audioContext.destination,
  });
  return audioContext;
};

export const getAudioContext = () => {
  if (!audioContext) {
    console.log('[audiodbg] AudioContext not initialized, creating...');
    return setDefaultAudioContext();
  }

  return audioContext;
};

export function getAudioContextCurrentTime() {
  return getAudioContext().currentTime;
}
