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
package org.allbinary.layer;

import javax.microedition.lcdui.Graphics;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullLayer extends Layer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NullLayer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NullLayer;
    private static function get_instance() : NullLayer { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NullLayer
    #else
    private static final instance : NullLayer = new NullLayer()
    #end
    ;
    public static function getInstance() : NullLayer {
        return NullLayer.instance;
    }

    public function new() {
        super(0, 0);
    }

    public override function paint(graphics : Graphics) : Void {
    }

}

