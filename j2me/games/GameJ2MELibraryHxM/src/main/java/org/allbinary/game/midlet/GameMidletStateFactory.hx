// Generated Code Do Not Modify
package org.allbinary.game.midlet;

import org.allbinary.game.state.GameState;
import org.allbinary.game.state.GameStateFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonLabels;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameMidletStateFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_INSTANCE = new GameMidletStateFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_INSTANCE : GameMidletStateFactory;
    private static function get_INSTANCE() : GameMidletStateFactory { ensureJavaStaticFields(); return jvalue_INSTANCE; }
    private static var INSTANCE(get, never) : GameMidletStateFactory
    #else
    private static final INSTANCE : GameMidletStateFactory = new GameMidletStateFactory()
    #end
    ;
    private var currentGameState : GameState = GameStateFactory.getInstance().NO_GAME_STATE;
    public function new() {
    }

    public static function getInstance() : GameMidletStateFactory {
        return GameMidletStateFactory.INSTANCE;
    }

    public function getCurrentGameState() : GameState {
        return this.currentGameState;
    }

    public function setCurrentGameState(currentGameState : GameState) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(CommonLabels.getInstance().CURRENT).append(" GameState: ").append(StringUtil.getInstance().toString(currentGameState))), this, "setCurrentGameState");
        this.currentGameState = currentGameState;
    }

}

