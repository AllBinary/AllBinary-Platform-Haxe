// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_AndroidMediaPlayerOnPrepar_1fgvoup extends AMPWL_MediaPlayerOnPreparedListe_0rnzoj9 {
    public var jouterAndroidMediaPlayerOnPreparedListener : AndroidMediaPlayerWrapperListener;
    private final ON_PREPARE : String = "onPrepare()";
    private final androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener;
    public function new(jouter : AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener) {
        super(jouter);
        this.jouterAndroidMediaPlayerOnPreparedListener = jouter;
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
    }

    public override function onPrepared(mp : MediaPlayer) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        logUtil.putF(commonStrings.START, this, this.ON_PREPARE);
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(javax.microedition.media.PlayerListener.PlayerListenerFields.DEVICE_AVAILABLE);
    }

}

