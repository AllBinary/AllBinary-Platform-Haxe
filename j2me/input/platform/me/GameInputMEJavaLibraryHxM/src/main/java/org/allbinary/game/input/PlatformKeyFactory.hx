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

    public function getString(keyCode : Int) : String {
        return J2MEGameKey.getString(keyCode);
    }

    public function isSubmission(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isSubmission(input);
    }

    public function isDelete(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isDelete(input);
    }

    public function isBackSpace(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isBackSpace(input);
    }

    public function isLeft(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isLeft(input);
    }

    public function isRight(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isRight(input);
    }

    public function isUp(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isUp(input);
    }

    public function isDown(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isDown(input);
    }

    public function isEnter(input : Input) : Bool {
        return J2MEKeyFactory.getInstance().isEnter(input);
    }

    public function new() {
    }
}

