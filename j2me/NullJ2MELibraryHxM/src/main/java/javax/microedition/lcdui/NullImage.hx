/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package javax.microedition.lcdui;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullImage {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_IMAGE = new Image();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final NULL_IMAGE_ARRAY : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    #if cpp
    private static var jvalue_NULL_IMAGE : Image;
    private static function get_NULL_IMAGE() : Image { ensureJavaStaticFields(); return jvalue_NULL_IMAGE; }
    public static var NULL_IMAGE(get, never) : Image
    #else
    public static final NULL_IMAGE : Image = new Image()
    #end
    ;
    public function new() {
    }
}

