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
package org.allbinary.canvas;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.MainFeatureFactory;
import javax.microedition.lcdui.CommandListener;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FullScreenUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FullScreenUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FullScreenUtil;
    private static function get_instance() : FullScreenUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FullScreenUtil
    #else
    private static final instance : FullScreenUtil = new FullScreenUtil()
    #end
    ;
    public static function getInstance() : FullScreenUtil {
        return FullScreenUtil.instance;
    }

    // throws Exception
    public function initOnRun(fullScreenInterface : Canvas, commandListener : CommandListener) : Void {
        ((cast fullScreenInterface : RunnableCanvas)).waitOnNotify(0);
        if (commandListener != null) {
            this.init(fullScreenInterface);
        }
    }

    public function init(fullScreenInterface : Canvas) : Void {
        final mainFeatureFactory : MainFeatureFactory = MainFeatureFactory.getInstance();
        var features : Features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN)) {
            fullScreenInterface.setFullScreenMode(true);
        } else {
            fullScreenInterface.setFullScreenMode(false);
        }
    }

    public function isScreenChange(isFullScreen : Bool) : Bool {
        var mainFeatureFactory : MainFeatureFactory = MainFeatureFactory.getInstance();
        var features : Features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN) != isFullScreen) {
            return true;
        }
        return false;
    }

    public function isScreenChangeCanvas(fullScreenInterface : Canvas) : Bool {
        return this.isScreenChange(fullScreenInterface.isFullScreenMode());
    }

    public function new() {
    }
}

