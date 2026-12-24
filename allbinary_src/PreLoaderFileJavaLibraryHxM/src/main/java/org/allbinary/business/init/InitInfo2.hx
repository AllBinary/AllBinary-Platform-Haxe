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
package org.allbinary.business.init;

import org.allbinary.logic.io.file.directory.Directory;
import org.allbinary.logic.io.path.AbPath;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InitInfo2 {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new InitInfo2();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : InitInfo2;
    private static function get_instance() : InitInfo2 { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : InitInfo2
    #else
    private static final instance : InitInfo2 = new InitInfo2()
    #end
    ;
    public static function getInstance() : InitInfo2 {
        return InitInfo2.instance;
    }

    private final directory : Directory = Directory.getInstance();
    public function isTestHtmlPathValid(value : AbPath) : Bool {
        return this.directory.create_AbPath(value);
    }

    public function isMainPathValid(value : AbPath) : Bool {
        return this.directory.create_AbPath(value);
    }

    public function new() {
    }
}

