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
package org.allbinary.string;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommonStateStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CommonStateStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CommonStateStrings;
    private static function get_instance() : CommonStateStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CommonStateStrings
    #else
    private static final instance : CommonStateStrings = new CommonStateStrings()
    #end
    ;
    public static function getInstance() : CommonStateStrings {
        return CommonStateStrings.instance;
    }

    public final CONTEXT : String = "Context: ";
    public final FINISH : String = "finish";
    public final CREATE : String = "onCreate";
    public final START : String = "onStart";
    public final RESTART : String = "onRestart";
    public final RESUME : String = "onResume";
    public final PAUSE : String = "onPause";
    public final STOP : String = "onStop";
    public final DESTROY : String = "onDestroy";
    public final BIND : String = "onBind";
    public final ON_SAVE_INSTANCE_STATE : String = "onSaveInstanceState";
    public final ON_START_COMMAND : String = "onStartCommand";
    public function new() {
    }
}

