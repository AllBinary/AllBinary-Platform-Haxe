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
package org.allbinary.view;

import org.allbinary.graphics.GPoint;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ViewPositionBase extends GPoint {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_VIEW_POSITION = new ViewPositionBase(0, 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_VIEW_POSITION : ViewPositionBase;
    private static function get_NULL_VIEW_POSITION() : ViewPositionBase { ensureJavaStaticFields(); return jvalue_NULL_VIEW_POSITION; }
    public static var NULL_VIEW_POSITION(get, never) : ViewPositionBase
    #else
    public static final NULL_VIEW_POSITION : ViewPositionBase = new ViewPositionBase(0, 0, 0)
    #end
    ;
    public function new(x : Int, y : Int, z : Int) {
        super(x, y, z);
    }

    public function getX2() : Int {
        return this.getX();
    }

    public function getY2() : Int {
        return this.getY();
    }

    public function getZ2() : Int {
        return this.getZ();
    }

    public function setAllbinaryLayer(allbinaryLayer : Any) : Void {
    }

}

