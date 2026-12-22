// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_AndroidMediaPlayerOnBuffer_1edyap2 extends AMPWL_MediaPlayerOnBufferingUpda_09mi6ae {
    public var jouterAndroidMediaPlayerOnBufferingUpdateListener : AndroidMediaPlayerWrapperListener;
    private final ON_BUFFERING_UPDATE : String = "onBufferingUpdate()";
    private final androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener;
    public function new(jouter : AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener) {
        super(jouter);
        this.jouterAndroidMediaPlayerOnBufferingUpdateListener = jouter;
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
    }

    public override function onBufferingUpdate(mediaPlayer : MediaPlayer, i : Int) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        logUtil.putF(Std.string(new StringMaker().append("Update buffer: ").appendint(i).append("%")), this, this.ON_BUFFERING_UPDATE);
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(javax.microedition.media.PlayerListener.PlayerListenerFields.DEVICE_UNAVAILABLE);
    }

}

