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
package org.allbinary.game.score;

import org.allbinary.thread.ARunnable;
import org.allbinary.game.BasicHighScoresGameInfoFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameType;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.score.remote.RemoteHighScores;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.system.SoftwareInformation;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.thread.SecondaryThreadPool;

@:allow(org.allbinary.game.score) class BasicHighScoresFactory extends HighScoresBase {
    public final logUtil : LogUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    private final softwareInformation : SoftwareInformation;
    public function new(abeClientInformation : AbeClientInformationInterface, softwareInformation : SoftwareInformation) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.highScoresArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
    }

    private final highScoresArray : haxe.ds.Vector<HighScores>;
    private final TOP : String = "Top";
    private final SCORES : String = "Scores";
    private final PERSONAL_HIGH_SCORES : String = "Personal Top Scores";
    private final WORLD_TOP_SCORES : String = "World Top Scores";
    private final FETCH : String = "fetchHighScores";
    public override function fetchHighScores(gameInfo : GameInfo, highScoresResultsListener : HighScoresResultsListener) : Void {
        this.logUtil.putF("Getting Remote/Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
    }

    public override function fetchHighScoresPreload(gameInfo : GameInfo, highScoresResultsListener : HighScoresResultsListener, preload : Bool) : Void {
        SecondaryThreadPool.getInstance().runTask(new BHSF_Anon_fetchHighScoresPreload_1f2ko6p(gameInfo, preload, highScoresResultsListener, this));
    }

    public override function createHighScoresHelper() : HighScoresHelperBaseInterface {
        return new HighScoresHelper2();
    }

    public static function loaded(index2 : Int) : Bool {
        if (index2 >= 0) {
            return true;
        }
        return false;
    }

}

