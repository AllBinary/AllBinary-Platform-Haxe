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
package org.allbinary.media;

import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScaleProperties {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScaleProperties();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScaleProperties;
    private static function get_instance() : ScaleProperties { ensureJavaStaticFields(); return jvalue_instance; }
    public static var instance(get, never) : ScaleProperties
    #else
    public static final instance : ScaleProperties = new ScaleProperties()
    #end
    ;
    public var scaleX : Float = 0.0;
    public var scaleY : Float = 0.0;
    public var scaleWidth : Int = 0;
    public var scaleHeight : Int = 0;
    public var shouldScale : Bool = false;
    public function toString() : String {
        return Std.string(new StringMaker().append(CommonLabels.getInstance().COLON_SEP).appendboolean(this.shouldScale).append("scaleX: ").appendfloat(this.scaleX).append("scaleY: ").appendfloat(this.scaleY).append("scaleWidth: ").appendint(this.scaleWidth).append("scaleHeight: ").appendint(this.scaleHeight));
    }

    public function new() {
    }
}

