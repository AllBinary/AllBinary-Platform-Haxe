// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_AndroidMediaPlayerOnComple_13jbp02 extends AMPWL_MediaPlayerOnCompletionLis_0car0p8 {
    public var jouterAndroidMediaPlayerOnCompletionListener : AndroidMediaPlayerWrapperListener;
    private final ON_COMPLETE : String = "onComplete()";
    private final androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener;
    public function new(jouter : AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener) {
        super(jouter);
        this.jouterAndroidMediaPlayerOnCompletionListener = jouter;
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
    }

    public override function onCompletion(mp : MediaPlayer) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        logUtil.putF(commonStrings.START, this, this.ON_COMPLETE);
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(javax.microedition.media.PlayerListener.PlayerListenerFields.END_OF_MEDIA);
    }

}

