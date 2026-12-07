// Generated Code Do Not Modify
package org.allbinary.graphics.form;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScreenInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScreenInfo();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScreenInfo;
    private static function get_instance() : ScreenInfo { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScreenInfo
    #else
    private static final instance : ScreenInfo = new ScreenInfo()
    #end
    ;
    public static function getInstance() : ScreenInfo {
        return ScreenInfo.instance;
    }

    public final SMALL_WIDTH : Int = 320;
    public final SMALL_HEIGHT : Int = 240;
    public final MEDIUM_WIDTH : Int = 800;
    public final MEDIUM_HEIGHT : Int = 600;
    public function new() {
    }
}

