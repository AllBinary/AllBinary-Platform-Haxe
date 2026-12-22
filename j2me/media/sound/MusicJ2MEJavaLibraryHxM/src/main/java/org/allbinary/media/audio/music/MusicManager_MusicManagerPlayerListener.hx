// Generated Code Do Not Modify
package org.allbinary.media.audio.music;

import org.allbinary.thread.ARunnable;
import javax.microedition.media.Player;
import javax.microedition.media.PlayerListener;
import org.allbinary.AvianUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.audio.NoSound;
import org.allbinary.media.audio.PlayerStateUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

//Handle Media ending for Avian
@:allow(org.allbinary.media.audio.music) class MusicManager_MusicManagerPlayerListener implements PlayerListener {
    public var jouter : MusicManager;
    private final musicManager : MusicManager;
    public function new(jouter : MusicManager, musicManager : MusicManager) {
        this.jouter = jouter;
        this.musicManager = musicManager;
    }

    public function playerUpdate(player : Player, event : String, eventData : Any) : Void {
        PreLogUtil.put(event, this, this.musicManager.commonStrings.PROCESS);
        if (event == javax.microedition.media.PlayerListener.PlayerListenerFields.END_OF_MEDIA || event == javax.microedition.media.PlayerListener.PlayerListenerFields.STOPPED || event == javax.microedition.media.PlayerListener.PlayerListenerFields.CLOSED) {
            this.musicManager.reset();
        }
    }

}

