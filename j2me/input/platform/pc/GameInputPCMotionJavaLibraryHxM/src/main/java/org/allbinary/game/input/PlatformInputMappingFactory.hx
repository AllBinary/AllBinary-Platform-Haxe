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

import org.allbinary.game.input.mapping.PersistentInputMapping;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlatformInputMappingFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PlatformInputMappingFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PlatformInputMappingFactory;
    private static function get_instance() : PlatformInputMappingFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PlatformInputMappingFactory
    #else
    private static final instance : PlatformInputMappingFactory = new PlatformInputMappingFactory()
    #end
    ;
    public static function getInstance() : PlatformInputMappingFactory {
        return PlatformInputMappingFactory.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private var inputToGameKeyMapping : PersistentInputMapping = PersistentInputMapping.getNullInstance();
    public function getPersistentInputMappingInstance() : PersistentInputMapping {
        try {
            if (this.inputToGameKeyMapping == PersistentInputMapping.getNullInstance()) {
                this.inputToGameKeyMapping = new MotionLaptopGameInputMapping();
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.inputToGameKeyMapping;
    }

    public function new() {
    }
}

