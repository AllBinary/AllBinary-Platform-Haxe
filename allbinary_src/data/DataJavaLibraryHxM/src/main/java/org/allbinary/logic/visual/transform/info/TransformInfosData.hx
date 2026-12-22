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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformInfosData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformInfosData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TransformInfosData;
    private static function get_instance() : TransformInfosData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformInfosData
    #else
    private static final instance : TransformInfosData = new TransformInfosData()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : TransformInfosData {
        return TransformInfosData.instance;
    }

    public final NAME : String = "TRANSFORM_INFOS_NAME";
    public final GROUP : String = "TRANSFORM_INFOS_GROUP";
    public final ALL : String = "TRANSFORM_INFOS_ALL";
    public final PREVIEW : String = "TRANSFORM_INFOS_PREVIEW";
    public final SMALL_PREVIEW : String = "TRANSFORM_INFOS_SMALL_PREVIEW";
}

