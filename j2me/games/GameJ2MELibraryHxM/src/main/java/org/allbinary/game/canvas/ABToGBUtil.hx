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
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.NullCanvas;
import org.allbinary.game.layer.AllBinaryGameLayerManager;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ABToGBUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ABToGBUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ABToGBUtil;
    private static function get_instance() : ABToGBUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ABToGBUtil
    #else
    private static final instance : ABToGBUtil = new ABToGBUtil()
    #end
    ;
    public static function getInstance() : ABToGBUtil {
        return ABToGBUtil.instance;
    }

    public var abCanvas : Canvas = NullCanvas.NULL_CANVAS;
    public var allBinaryGameLayerManager : AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance();
    public function new() {
    }
}

