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
package org.allbinary.logic.communication.log.config.type;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LogConfigType {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_availableLogConfigTypes = new BasicArrayListD();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    private var name : String;
    private var description : String;
    #if cpp
    private static var jvalue_availableLogConfigTypes : BasicArrayList;
    private static function get_availableLogConfigTypes() : BasicArrayList { ensureJavaStaticFields(); return jvalue_availableLogConfigTypes; }
    private static function set_availableLogConfigTypes(v : BasicArrayList) : BasicArrayList { ensureJavaStaticFields(); return jvalue_availableLogConfigTypes = v; }
    public static var availableLogConfigTypes(get, set) : BasicArrayList
    #else
    public static var availableLogConfigTypes : BasicArrayList = new BasicArrayListD()
    #end
    ;
    public function new(name : String, description : String) {
        this.name = name;
        this.description = description;
        LogConfigType.availableLogConfigTypes.add(this);
    }

    public function getName() : String {
        return this.name;
    }

    public function getDescription() : String {
        return this.description;
    }

    public function setName(value : String) : Void {
        this.name = value;
    }

    public function setDescription(value : String) : Void {
        this.description = value;
    }

}

