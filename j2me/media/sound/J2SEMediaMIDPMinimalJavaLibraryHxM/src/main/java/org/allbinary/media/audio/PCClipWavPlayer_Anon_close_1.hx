/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.media.audio;

import org.allbinary.thread.ARunnable;
import jre.io.ByteArrayInputStream;
import jre.io.InputStream;
import javax.microedition.media.Control;
import javax.microedition.media.MediaException;
import javax.microedition.media.PlayerListener;
import javax.sound.sampled.AudioInputStream;
import javax.sound.sampled.AudioSystem;
import javax.sound.sampled.Clip;
import javax.sound.sampled.FloatControl;
import javax.sound.sampled.LineEvent;
import javax.sound.sampled.LineListener;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.thread.MusicThreadPool;

@:allow(org.allbinary.media.audio) class PCClipWavPlayer_Anon_close_1 extends ARunnable {
    public var jouter : PCClipWavPlayer;
    public function new(jouter : PCClipWavPlayer) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        try {
            jouter.close2();
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.PROCESS, e);
        }
    }

}

