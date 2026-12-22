// Generated Code Do Not Modify
package org.allbinary.media.audio.music;

import android.app.Service;
import android.content.Intent;
import android.media.MediaPlayer;
import android.os.IBinder;
import org.allbinary.android.NullAndroidCanvas;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStateStrings;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.ARunnable;

//A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
@:allow(org.allbinary.media.audio.music) class BaseMusicService_MusicRunnable extends ARunnable {
    private final baseMusicService : BaseMusicService;
    private final player : MediaPlayer;
    private final intent : Intent;
    public function new(baseMusicService : BaseMusicService, player : MediaPlayer, intent : Intent) {
        super();
        this.baseMusicService = baseMusicService;
        this.player = player;
        this.intent = intent;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final commonStateStrings : CommonStateStrings = CommonStateStrings.getInstance();
        try {
            while (this.player.isPlaying()) {
                logUtil.putF(this.baseMusicService.WAITING_FOR_MUSIC_TO_END, this, commonStateStrings.ON_START_COMMAND);
                Sys.sleep(haxe.Int64.toInt(1200) / 1000);
            }
            this.baseMusicService.onStartCommandIntent(this.intent);
        } catch (e : haxe.Exception) {
            logUtil.put(commonStrings.EXCEPTION, this, commonStateStrings.ON_START_COMMAND, e);
        }
    }

}

