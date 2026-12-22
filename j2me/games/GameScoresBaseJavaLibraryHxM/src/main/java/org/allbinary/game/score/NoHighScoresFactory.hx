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

import org.allbinary.game.GameInfo;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoHighScoresFactory extends HighScoresBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoHighScoresFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instance : NoHighScoresFactory;
    private static function get_instance() : NoHighScoresFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NoHighScoresFactory
    #else
    private static final instance : NoHighScoresFactory = new NoHighScoresFactory()
    #end
    ;
    public static function getInstance() : NoHighScoresFactory {
        return NoHighScoresFactory.instance;
    }

    public final NO_HIGH_SCORES : haxe.ds.Vector<HighScores>;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.NO_HIGH_SCORES = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    }

    public override function fetchHighScores(gameInfo : GameInfo, highScoresResultsListener : HighScoresResultsListener) : Void {
        this.logUtil.putF("Getting No HighScores", this, "fetchHighScores");
        highScoresResultsListener.setHighScoresArray(this.NO_HIGH_SCORES);
    }

    public override function createHighScoresHelper() : HighScoresHelperBaseInterface {
        return new HighScoresHelperBase();
    }

}

