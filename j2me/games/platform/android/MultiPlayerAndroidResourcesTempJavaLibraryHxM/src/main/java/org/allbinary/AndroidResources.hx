// Generated Code Do Not Modify
package org.allbinary;

import org.allbinary.game.testgamedemo.R;
import org.allbinary.game.testgamedemo.R_Jdrawable;
import org.allbinary.game.testgamedemo.R_Jid;
import org.allbinary.game.testgamedemo.R_Jlayout;
import org.allbinary.game.testgamedemo.R_Jraw;
import org.allbinary.game.testgamedemo.R_Jstring;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AndroidResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AndroidResources;
    private static function get_instance() : AndroidResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AndroidResources
    #else
    private static final instance : AndroidResources = new AndroidResources()
    #end
    ;
    public static function getInstance() : AndroidResources {
        return AndroidResources.instance;
    }

    public var Jdrawable : R_Jdrawable = new R_Jdrawable();
    public var Jid : R_Jid = new R_Jid();
    public var Jlayout : R_Jlayout = new R_Jlayout();
    public var Jraw : R_Jraw = new R_Jraw();
    public var Jstring : R_Jstring = new R_Jstring();
    public function new() {
    }
}

