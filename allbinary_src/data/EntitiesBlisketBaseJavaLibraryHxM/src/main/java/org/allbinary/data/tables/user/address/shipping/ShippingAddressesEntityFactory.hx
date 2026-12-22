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
package org.allbinary.data.tables.user.address.shipping;

import org.allbinary.data.tables.user.address.StreetAddressesEntity;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ShippingAddressesEntityFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ShippingAddressesEntityFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ShippingAddressesEntityFactory;
    private static function get_instance() : ShippingAddressesEntityFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ShippingAddressesEntityFactory
    #else
    private static final instance : ShippingAddressesEntityFactory = new ShippingAddressesEntityFactory()
    #end
    ;
    public static function getInstance() : ShippingAddressesEntityFactory {
        return ShippingAddressesEntityFactory.instance;
    }

    public function new() {
    }

    public function getInstanceFor(userName : String) : StreetAddressesEntity {
        try {
            return new ShippingAddressesEntity(userName);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getShippingAddressesEntityInstance()", e);
            }
            return null;
        }
    }

}

