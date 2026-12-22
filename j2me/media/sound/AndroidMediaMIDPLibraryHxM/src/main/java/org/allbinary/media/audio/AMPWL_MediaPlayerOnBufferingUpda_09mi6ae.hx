// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_MediaPlayerOnBufferingUpda_09mi6ae implements MediaPlayer_OnBufferingUpdateListener {
    public var jouter : AndroidMediaPlayerWrapperListener;
    public function onBufferingUpdate(mediaPlayer : MediaPlayer, i : Int) : Void {
    }

    public function new(jouter : AndroidMediaPlayerWrapperListener) {
        this.jouter = jouter;
    }

}

