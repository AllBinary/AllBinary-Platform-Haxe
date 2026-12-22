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
package org.allbinary.graphics.displayable.screen;

import org.allbinary.game.paint.FullScreenPaintable;
import org.allbinary.graphics.paint.Paintable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FullScreenPaintableFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FullScreenPaintableFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FullScreenPaintableFactory;
    private static function get_instance() : FullScreenPaintableFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FullScreenPaintableFactory
    #else
    private static final instance : FullScreenPaintableFactory = new FullScreenPaintableFactory()
    #end
    ;
    public static function getInstance() : FullScreenPaintableFactory {
        return FullScreenPaintableFactory.instance;
    }

    public var paintable : Paintable = FullScreenPaintable.getInstance();
    public function new() {
    }
}

