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

@:allow(org.allbinary.game.score) class BHSF_Anon_fetchHighScoresPreload_1f2ko6p extends ARunnable {
    public var gameInfo : GameInfo;
    public var preload : Bool;
    public var highScoresResultsListener : HighScoresResultsListener;
    public var jouter : BasicHighScoresFactory;
    public function new(gameInfo : GameInfo, preload : Bool, highScoresResultsListener : HighScoresResultsListener, jouter : BasicHighScoresFactory) {
        super();
        this.gameInfo = gameInfo;
        this.preload = preload;
        this.highScoresResultsListener = highScoresResultsListener;
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            logUtil.putF(jouter.commonStrings.START, this, jouter.FETCH);
            jouter.highScoresArray[0] = RecordStoreHighScores.getInstance(jouter.abeClientInformation, gameInfo, jouter.TOP, jouter.PERSONAL_HIGH_SCORES, jouter.SCORES, new ScoreComparator(true));
            final gameType : GameType = gameInfo.getGameType();
            final gameTypeFactory : GameTypeFactory = GameTypeFactory.getInstance();
            var gameInfo2 : GameInfo = gameInfo;
            if (gameType == gameTypeFactory.SINGLE_PLAYER || gameType == gameTypeFactory.BOT) {
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().SINGLE_PLAYER_SERVER;
            } else if (gameType == gameTypeFactory.MULTI_PLAYER) {
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().MULTI_PLAYER_SERVER;
            }
            jouter.highScoresArray[1] = RemoteHighScores.getInstancePreload(jouter.abeClientInformation, jouter.softwareInformation, gameInfo2, jouter.WORLD_TOP_SCORES, jouter.SCORES, BooleanFactory.getInstance().FALSE, preload);
            logUtil.putF(jouter.commonStrings.END, this, jouter.FETCH);
            LastFetchHighScoresFactory.getInstance().highScoresArray = jouter.highScoresArray;
            highScoresResultsListener.setHighScoresArray(jouter.highScoresArray);
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.FETCH, e);
        }
    }

}

