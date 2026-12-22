// Generated Code Do Not Modify
package org.allbinary.game.input;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlatformKeyFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : PlatformKeyFactory {
        if (PlatformKeyFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            PlatformKeyFactory.instance = new PlatformKeyFactory();
        }
        return (cast PlatformKeyFactory.instance : PlatformKeyFactory);
    }

    private final androidKeyFactory : AndroidKeyFactory = ActivityFractureControllerUtilFactory.getInstance();
    public function getString(keyCode : Int) : String {
        return AndroidGameKey.getString(keyCode);
    }

    public function isSubmission(input : Input) : Bool {
        return this.androidKeyFactory.isSubmission(input);
    }

    public function isDelete(input : Input) : Bool {
        return this.androidKeyFactory.isDelete(input);
    }

    public function isBackSpace(input : Input) : Bool {
        return this.androidKeyFactory.isBackSpace(input);
    }

    public function isLeft(input : Input) : Bool {
        return this.androidKeyFactory.isLeft(input);
    }

    public function isRight(input : Input) : Bool {
        return this.androidKeyFactory.isRight(input);
    }

    public function isUp(input : Input) : Bool {
        return this.androidKeyFactory.isUp(input);
    }

    public function isDown(input : Input) : Bool {
        return this.androidKeyFactory.isDown(input);
    }

    public function isEnter(input : Input) : Bool {
        return this.androidKeyFactory.isEnter(input);
    }

    public function new() {
    }
}

