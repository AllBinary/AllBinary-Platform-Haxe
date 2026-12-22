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

@:allow(org.allbinary.media.audio.music) class BaseMusicService extends Service {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final commonStateStrings : CommonStateStrings;
    private final ALREADY_PLAYING : String = "This is one song per music service";
    private final WAITING_FOR_MUSIC_TO_END : String = "Waiting for music to end";
    private var player : MediaPlayer;
    private var songId : Int;
    private var leftVolume : Int;
    private var rightVolume : Int;
    public override function onBind(intent : Intent) : IBinder {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.BIND);
        return null;
    }

    public override function onCreate() : Void {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.CREATE);
    }

    public override function onDestroy() : Void {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.DESTROY);
        if (this.player != NullAndroidCanvas.NULL_MEDIA_PLAYER) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.stop();
            this.player.reset();
            this.player.release();
        }
    }

    public function pause() : Void {
        if (this.player != NullAndroidCanvas.NULL_MEDIA_PLAYER) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.pause();
        }
    }

    public function resume() : Void {
        if (this.player != NullAndroidCanvas.NULL_MEDIA_PLAYER && !this.player.isPlaying()) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.RESUME);
            this.player.start();
        }
    }

    public function start() : Void {
        this.player = MediaPlayer.create(this, this.songId);
        this.player.setVolume((this.leftVolume) / 100.0, (this.rightVolume) / 100.0);
        this.player.setLooping(false);
        this.player.start();
    }

    public override function onStart(intent : Intent, startid : Int) : Void {
        this.onStartCommandIntent(intent);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.START);
    }

    public override function onStartCommand(intent : Intent, flags : Int, startId : Int) : Int {
        this.onStartCommandIntent(intent);
        return Service.START_STICKY;
    }

    public function onStartCommandIntent(intent : Intent) : Void {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.ON_START_COMMAND);
        final musicStrings : MusicStrings = MusicStrings.getInstance();
        if (intent != null) {
            final command : Int = intent.getIntExtra(this.commonStateStrings.ON_START_COMMAND, -1);
            this.logUtil.putF(CommonLabels.getInstance().COMMAND_LABEL + command, this, this.commonStateStrings.ON_START_COMMAND);
            if (command == 1) {
                this.pause();
                return;
            } else if (command == 2) {
                this.resume();
                return;
            } else {
                this.songId = intent.getIntExtra(musicStrings.SONG_EXTRA, -1);
                this.leftVolume = intent.getIntExtra(musicStrings.LEFT_VOLUME, -1);
                this.rightVolume = intent.getIntExtra(musicStrings.RIGHT_VOLUME, -1);
            }
        } else {
            throw new jre.lang.JavaException("Started service without intent");
        }
        if (this.songId != -1) {
            null;
            if (this.player != NullAndroidCanvas.NULL_MEDIA_PLAYER && this.player.isPlaying()) {
                final player : MediaPlayer = this.player;
                this.logUtil.putF(this.ALREADY_PLAYING, this, this.commonStateStrings.ON_START_COMMAND);
                final runnable : Runnable = new BaseMusicService_MusicRunnable(this, player, intent);
                final thread : Thread = new Thread(runnable);
                thread.start();
                return;
            }
            this.start();
        }
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.commonStateStrings = CommonStateStrings.getInstance();
        this.player = NullAndroidCanvas.NULL_MEDIA_PLAYER;
        this.songId = -1;
        this.leftVolume = -1;
        this.rightVolume = -1;
    }
}

