/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.business.user.role;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicUserRoles {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicUserRoles();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicUserRoles;
    private static function get_instance() : BasicUserRoles { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicUserRoles
    #else
    private static final instance : BasicUserRoles = new BasicUserRoles()
    #end
    ;
    public static function getInstance() : BasicUserRoles {
        return BasicUserRoles.instance;
    }

    public final roleVector : BasicArrayList = new BasicArrayListD();
    // throws Exception
    public function getRole(role : String) : BasicUserRole {
        final roleVector : BasicArrayList = this.getAll();
        final size : Int = roleVector.size();
        for (index in 0...size) {
            var userRole : BasicUserRole = (cast roleVector.get(index) : BasicUserRole);
            if (Reflect.compare(role, Std.string(userRole)) == 0) {
                return userRole;
            }
        }
        throw new jre.lang.JavaException("Unable to get role - Unknown Role");
    }

    public function getAll() : BasicArrayList {
        return this.roleVector;
    }

    public function new() {
    }
}

