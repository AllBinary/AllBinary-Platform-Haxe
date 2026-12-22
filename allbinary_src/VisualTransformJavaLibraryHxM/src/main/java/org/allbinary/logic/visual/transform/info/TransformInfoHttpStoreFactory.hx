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
package org.allbinary.logic.visual.transform.info;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformInfoHttpStoreFactory implements TransformInfoFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformInfoHttpStoreFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TransformInfoHttpStoreFactory;
    private static function get_instance() : TransformInfoHttpStoreFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformInfoHttpStoreFactory
    #else
    private static final instance : TransformInfoHttpStoreFactory = new TransformInfoHttpStoreFactory()
    #end
    ;
    public static function getInstance() : TransformInfoHttpStoreFactory {
        return TransformInfoHttpStoreFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(databaseHashMap : HashMap<Dynamic, Dynamic>, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : TransformInfoInterface {
        return new TransformInfoHttpStore(databaseHashMap, propertiesHashMap, pageContext);
    }

}

