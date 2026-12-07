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
package org.allbinary.game.displayable;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.NullRunnable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AlwaysRepaintBehavior extends RepaintBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new AlwaysRepaintBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : AlwaysRepaintBehavior;
    private static function get_instanceC() : AlwaysRepaintBehavior { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : AlwaysRepaintBehavior
    #else
    private static final instanceC : AlwaysRepaintBehavior = new AlwaysRepaintBehavior()
    #end
    ;
    public static function getInstance() : AlwaysRepaintBehavior {
        return AlwaysRepaintBehavior.instanceC;
    }

    private final NAME_AlwaysRepaintBehavior : String = "AlwaysRepaintBehavior";
    public override function repaint(canvas : Canvas) : Void {
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL)) {
            DisplayInfoSingleton.getInstance().process();
        } else {
            final thread : Thread = new Thread(new RepaintRunnable(canvas), this.NAME_AlwaysRepaintBehavior);
            thread.start();
        }
    }

    public override function onChangeRepaint(canvas : Canvas) : Void {
    }

    public function new() {
        super();
    }
}

