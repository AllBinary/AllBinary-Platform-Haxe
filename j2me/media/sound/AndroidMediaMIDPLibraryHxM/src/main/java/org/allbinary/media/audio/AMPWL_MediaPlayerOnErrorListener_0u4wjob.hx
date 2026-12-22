// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_MediaPlayerOnErrorListener_0u4wjob implements MediaPlayer_OnErrorListener {
    public var jouter : AndroidMediaPlayerWrapperListener;
    public function onError(mp : MediaPlayer, what : Int, extra : Int) : Bool {
        return false;
    }

    public function new(jouter : AndroidMediaPlayerWrapperListener) {
        this.jouter = jouter;
    }

}

