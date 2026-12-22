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
package org.allbinary.data.tables.user.commerce.inventory.item.permissions;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PermissionItemsEntityFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PermissionItemsEntityFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : PermissionItemsEntityFactory;
    private static function get_instance() : PermissionItemsEntityFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PermissionItemsEntityFactory
    #else
    private static final instance : PermissionItemsEntityFactory = new PermissionItemsEntityFactory()
    #end
    ;
    public static function getInstance() : PermissionItemsEntityFactory {
        return PermissionItemsEntityFactory.instance;
    }

    public function new() {
    }

    public static function getPermissionItemsEntityInstance() : PermissionItemsEntity {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            return new PermissionItemsEntity();
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                logUtil.put(commonStrings.EXCEPTION, "PermissionItemsEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

}

