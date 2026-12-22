/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.data.tree.dom;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class URIResolverStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new URIResolverStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : URIResolverStrings;
    private static function get_instance() : URIResolverStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : URIResolverStrings
    #else
    private static final instance : URIResolverStrings = new URIResolverStrings()
    #end
    ;
    public static function getInstance() : URIResolverStrings {
        return URIResolverStrings.instance;
    }

    public final IMPORT_URL : String = "/{import url}";
    public final ATTEMPT : String = "attempt to use xsl:import: href=";
    public final BASE : String = "\nBase= ";
    public final NEW_PATH : String = "\nNew path= ";
    public final NOTE : String = "\nNote: ";
    public final URL_GLOBAL : String = " is a urlglobal";
    public final REQUIRED_EXTENSION : String = "\nRequired Extension: ";
    public final RESOLVE : String = "resolve";
    public function new() {
    }
}

