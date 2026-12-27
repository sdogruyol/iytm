// Reads what the Mac shows as Now Playing, as Control Centre does, in the
// lines dev/smtc_probe.ps1 gives on Windows: app, title, artist, album,
// playback status, whether it has a cover; then its timeline: title, length
// and position in seconds. With -Toggle it presses play/pause when the song
// is -Title, with -Seek it moves that one there. Writes the lines to -Out.
// For iytm's self-test: osascript -l JavaScript dev/now_playing_probe.js ...
//
// MediaRemote answers only programs of the system's, which osascript is.
ObjC.import('Foundation');

function run(argv) {
  const has = (name) => argv.includes(name);
  const arg = (name) => (has(name) ? argv[argv.indexOf(name) + 1] : '');
  $.NSBundle.bundleWithPath('/System/Library/PrivateFrameworks/MediaRemote.framework/').load;
  ObjC.bindFunction('MRMediaRemoteSendCommand', ['bool', ['int', 'id']]);
  ObjC.bindFunction('MRMediaRemoteSetElapsedTime', ['void', ['double']]);
  const request = $.NSClassFromString('MRNowPlayingRequest');
  const lines = [];
  const item = request.localNowPlayingItem;
  if (!item.isNil()) {
    const info = item.nowPlayingInfo;
    const get = (key) => {
      const v = info.valueForKey('kMRMediaRemoteNowPlayingInfo' + key);
      return v.isNil() ? '' : ObjC.unwrap(v.description);
    };
    const title = get('Title');
    const client = request.localNowPlayingPlayerPath.client;
    const app = ObjC.unwrap(client.bundleIdentifier) || ObjC.unwrap(client.displayName) || '';
    const cover = item.metadata.artworkAvailable ? 'True' : 'False';
    lines.push(['session', app, title, get('Artist'), get('Album'), request.localIsPlaying ? 'Playing' : 'Paused', cover].join('\t'));
    lines.push(['timeline', title, get('Duration'), String(item.metadata.calculatedPlaybackPosition)].join('\t'));
    if (title === arg('-Title')) {
      if (has('-Toggle')) lines.push('toggled\t' + ($.MRMediaRemoteSendCommand(2, $()) ? 'True' : 'False'));
      if (has('-Seek')) {
        $.MRMediaRemoteSetElapsedTime(parseFloat(arg('-Seek')));
        lines.push('seeked\tTrue');
      }
      // Sent on by another thread: not cut off by the end of this program.
      delay(0.3);
    }
  }
  const text = lines.join('\n');
  if (has('-Out')) $(text).writeToFileAtomicallyEncodingError(arg('-Out'), true, $.NSUTF8StringEncoding, null);
  return text;
}
