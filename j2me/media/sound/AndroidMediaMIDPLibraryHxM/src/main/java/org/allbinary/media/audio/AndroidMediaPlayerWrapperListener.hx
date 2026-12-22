// Generated Code Do Not Modify
package org.allbinary.media.audio;

import javax.microedition.media.PlayerListener;
import android.media.MediaPlayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.media.audio) class AndroidMediaPlayerWrapperListener {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private var androidMediaPlayerWrapper : AndroidMediaPlayerWrapper = AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER;
    public function new(androidMediaPlayerWrapper : AndroidMediaPlayerWrapper) {
        this.mOnBufferingUpdateListener = new AMPWL_AndroidMediaPlayerOnBuffer_1edyap2(this, this);
        this.mOnPreparedListener = new AMPWL_AndroidMediaPlayerOnPrepar_1fgvoup(this, this);
        this.mOnErrorListener = new AMPWL_AndroidMediaPlayerOnErrorL_0v8yxc1(this, this);
        this.mOnCompletionListener = new AMPWL_AndroidMediaPlayerOnComple_13jbp02(this, this);
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper;
            final mediaPlayer : MediaPlayer = androidMediaPlayerWrapper.getMediaPlayer();
            mediaPlayer.setOnCompletionListener(this.mOnCompletionListener);
            mediaPlayer.setOnBufferingUpdateListener(this.mOnBufferingUpdateListener);
            mediaPlayer.setOnPreparedListener(this.mOnPreparedListener);
            mediaPlayer.setOnErrorListener(this.mOnErrorListener);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    private var mOnBufferingUpdateListener : MediaPlayer_OnBufferingUpdateListener;
    private var mOnPreparedListener : MediaPlayer_OnPreparedListener;
    private var mOnErrorListener : MediaPlayer_OnErrorListener;
    private var mOnCompletionListener : MediaPlayer_OnCompletionListener;
}

