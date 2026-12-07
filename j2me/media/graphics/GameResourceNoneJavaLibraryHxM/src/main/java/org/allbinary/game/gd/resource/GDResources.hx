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
package org.allbinary.game.gd.resource;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDResources;
    private static function get_instance() : GDResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDResources
    #else
    private static final instance : GDResources = new GDResources()
    #end
    ;
    public static function getInstance() : GDResources {
        return GDResources.instance;
    }

    public final resourceStringArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy(([] : Array<String>));
    public var currentLayoutRequiredTotal : Int = 0;
    public function new() {
    }
}

