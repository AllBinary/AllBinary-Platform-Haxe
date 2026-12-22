// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AMPWL_AndroidMediaPlayerOnErrorL_0v8yxc1 extends AMPWL_MediaPlayerOnErrorListener_0u4wjob {
    public var jouterAndroidMediaPlayerOnErrorListener : AndroidMediaPlayerWrapperListener;
    private final ON_ERROR : String = "onError()";
    private final androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener;
    public function new(jouter : AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener : AndroidMediaPlayerWrapperListener) {
        super(jouter);
        this.jouterAndroidMediaPlayerOnErrorListener = jouter;
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
    }

    public override function onError(mp : MediaPlayer, what : Int, extra : Int) : Bool {
        final logUtil : LogUtil = LogUtil.getInstance();
        logUtil.putF(Std.string(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append("What: ").appendint(what).append(" Extra: ").appendint(extra)), this, this.ON_ERROR);
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(javax.microedition.media.PlayerListener.PlayerListenerFields.ERROR);
        return true;
    }

}

