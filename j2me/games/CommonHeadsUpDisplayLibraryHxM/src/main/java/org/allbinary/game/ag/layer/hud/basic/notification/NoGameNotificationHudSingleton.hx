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
package org.allbinary.game.ag.layer.hud.basic.notification;

import org.allbinary.game.graphics.hud.BasicHudFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoGameNotificationHudSingleton {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoGameNotificationHudSingleton();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : NoGameNotificationHudSingleton;
    private static function get_instance() : NoGameNotificationHudSingleton { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NoGameNotificationHudSingleton
    #else
    private static final instance : NoGameNotificationHudSingleton = new NoGameNotificationHudSingleton()
    #end
    ;
    public static function getInstance() : NoGameNotificationHudSingleton {
        return NoGameNotificationHudSingleton.instance;
    }

    private var gameNotificationHud : GameNotificationHud = GameNotificationHud.NULL_GAME_NOTIFICATION;
    public function new() {
        try {
            final basicHudFactory : BasicHudFactory = BasicHudFactory.getInstance();
            this.gameNotificationHud = new NoGameGameNotificationHud();
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }

    public function getGameNotificationHud() : GameNotificationHud {
        return this.gameNotificationHud;
    }

}

