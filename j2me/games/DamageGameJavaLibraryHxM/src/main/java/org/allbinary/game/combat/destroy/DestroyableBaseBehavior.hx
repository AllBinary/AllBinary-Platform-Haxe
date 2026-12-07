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
package org.allbinary.game.combat.destroy;

import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DestroyableBaseBehavior implements DestroyableInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DestroyableBaseBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DestroyableBaseBehavior;
    private static function get_instance() : DestroyableBaseBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DestroyableBaseBehavior
    #else
    private static final instance : DestroyableBaseBehavior = new DestroyableBaseBehavior()
    #end
    ;
    public static function getInstance() : DestroyableBaseBehavior {
        return DestroyableBaseBehavior.instance;
    }

    public function getName() : String {
        return std.Type.getClassName(std.Type.getClass(this));
    }

    // throws Exception
    public function isDestroyed() : Bool {
        throw new jre.lang.JavaException(CommonStrings.getInstance().NOT_IMPLEMENTED);
    }

    public function setDestroyed(destroyed : Bool) : Void {
    }

    public function new() {
    }
}

