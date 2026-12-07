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
package org.allbinary.graphics;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RectangleFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : Rectangle;
    private static function get_SINGLETON() : Rectangle { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    public static var SINGLETON(get, never) : Rectangle
    #else
    public static final SINGLETON : Rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0)
    #end
    ;
    public static final ARRAY_OF_ARRAYS : haxe.ds.Vector<haxe.ds.Vector<Rectangle>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    public function new() {
    }
}

