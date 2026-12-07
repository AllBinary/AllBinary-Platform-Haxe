/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.game.displayable.canvas;

import org.allbinary.game.GameTypeFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DemoGameBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DemoGameBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : DemoGameBehavior;
    private static function get_instance() : DemoGameBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DemoGameBehavior
    #else
    private static final instance : DemoGameBehavior = new DemoGameBehavior()
    #end
    ;
    public static function getInstance() : DemoGameBehavior {
        return DemoGameBehavior.instance;
    }

    // throws Exception
    public function init() : Void {
    }

    public function pause(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    public function unPause(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    // throws Exception
    public function updateTouch(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    // throws Exception
    public function updateScreenButtonPaintable(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
        allBinaryGameCanvas.setTouchPaintableP(NullPaintable.getInstance());
    }

    // throws Exception
    public function setGameState(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    public function removeAllGameKeyInputListeners(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    // throws Exception
    public function updateEndGameProcessor(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    // throws Exception
    public function buildGame(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
    }

    // throws Exception
    public function run(allBinaryGameCanvas : AllBinaryGameCanvas) : Void {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        this.logUtil.putF(Std.string(GameTypeFactory.getInstance().BOT), this, commonStrings.RUN);
    }

    // throws Exception
    public function setHighScore(abeClientInformation : AbeClientInformationInterface, allBinaryGameCanvas : AllBinaryGameCanvas, name : String, score : haxe.Int64, autoSubmit : Bool, isLast : Bool) : Void {
    }

    public function new() {
    }
}

