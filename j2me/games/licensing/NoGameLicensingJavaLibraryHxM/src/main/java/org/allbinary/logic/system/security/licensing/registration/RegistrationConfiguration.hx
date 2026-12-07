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
package org.allbinary.logic.system.security.licensing.registration;

import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RegistrationConfiguration {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new RegistrationConfiguration();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : RegistrationConfiguration;
    private static function get_SINGLETON() : RegistrationConfiguration { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : RegistrationConfiguration
    #else
    private static final SINGLETON : RegistrationConfiguration = new RegistrationConfiguration()
    #end
    ;
    private var registrationCode : String = "No Registration Code";
    public final NAME : String = "registrationid";
    public function new() {
    }

    public static function getInstance() : RegistrationConfiguration {
        return RegistrationConfiguration.SINGLETON;
    }

    // throws Exception
    private function read() : Void {
    }

    // throws Exception
    public function write() : Void {
    }

    public function toString() : String {
        return Std.string(new StringMaker().append("Registration Code: ").append(this.getRegistrationCode()));
    }

    public function setRegistrationCode(registrationCode : String) : Void {
        this.registrationCode = registrationCode;
    }

    public function getRegistrationCode() : String {
        return this.registrationCode;
    }

}

