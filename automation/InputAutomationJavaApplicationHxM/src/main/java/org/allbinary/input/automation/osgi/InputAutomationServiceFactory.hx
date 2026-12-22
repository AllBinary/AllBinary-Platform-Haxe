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
package org.allbinary.input.automation.osgi;

import org.osgi.framework.Bundle;
import org.osgi.framework.ServiceFactory;
import org.osgi.framework.ServiceRegistration;
import org.allbinary.input.automation.InputAutomationJFrame;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputAutomationServiceFactory implements ServiceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_inputAutomationServiceFactory = new InputAutomationServiceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    #if cpp
    private static var jvalue_inputAutomationServiceFactory : InputAutomationServiceFactory;
    private static function get_inputAutomationServiceFactory() : InputAutomationServiceFactory { ensureJavaStaticFields(); return jvalue_inputAutomationServiceFactory; }
    private static var inputAutomationServiceFactory(get, never) : InputAutomationServiceFactory
    #else
    private static final inputAutomationServiceFactory : InputAutomationServiceFactory = new InputAutomationServiceFactory()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : InputAutomationServiceFactory {
        return InputAutomationServiceFactory.inputAutomationServiceFactory;
    }

    public function getService(bundle : Bundle, registration : ServiceRegistration) : Any {
        this.logUtil.putF(this.commonStrings.START, this, "getService");
        return InputAutomationJFrame.getInstance();
    }

    public function ungetService(bundle : Bundle, registration : ServiceRegistration, service : Any) : Void {
    }

}

