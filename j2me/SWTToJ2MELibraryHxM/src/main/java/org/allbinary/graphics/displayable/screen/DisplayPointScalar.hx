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

import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DisplayPointScalar {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DisplayPointScalar();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DisplayPointScalar;
    private static function get_instance() : DisplayPointScalar { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DisplayPointScalar
    #else
    private static final instance : DisplayPointScalar = new DisplayPointScalar()
    #end
    ;
    public static function getInstance() : DisplayPointScalar {
        return DisplayPointScalar.instance;
    }

    public function new() {
    }

    public function processX(value : Int) : Int {
        return value;
    }

    public function processY(value : Int) : Int {
        return value;
    }

    public function process(point : GPoint) : GPoint {
        return point;
    }

}

