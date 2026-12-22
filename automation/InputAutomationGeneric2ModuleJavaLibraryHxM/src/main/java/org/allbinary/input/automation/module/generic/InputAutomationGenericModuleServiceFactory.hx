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
package org.allbinary.input.automation.module.generic;

import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface;
import org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputAutomationGenericModuleServiceFactory extends InputAutomationModuleServiceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_inputAutomationGenericModuleServiceFactory = new InputAutomationGenericModuleServiceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil_InputAutomationGenericModuleServiceFactory : LogUtil;
    #if cpp
    private static var jvalue_inputAutomationGenericModuleServiceFactory : InputAutomationGenericModuleServiceFactory;
    private static function get_inputAutomationGenericModuleServiceFactory() : InputAutomationGenericModuleServiceFactory { ensureJavaStaticFields(); return jvalue_inputAutomationGenericModuleServiceFactory; }
    private static function set_inputAutomationGenericModuleServiceFactory(v : InputAutomationGenericModuleServiceFactory) : InputAutomationGenericModuleServiceFactory { ensureJavaStaticFields(); return jvalue_inputAutomationGenericModuleServiceFactory = v; }
    private static var inputAutomationGenericModuleServiceFactory(get, set) : InputAutomationGenericModuleServiceFactory
    #else
    private static var inputAutomationGenericModuleServiceFactory : InputAutomationGenericModuleServiceFactory = new InputAutomationGenericModuleServiceFactory()
    #end
    ;
    public function new() {
        super();
        this.logUtil_InputAutomationGenericModuleServiceFactory = LogUtil.getInstance();
        try {
            var inputAutomationModuleInterfaceArray : haxe.ds.Vector<InputAutomationModuleFactoryInterface> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
            inputAutomationModuleInterfaceArray[0] = new GenericModuleFactory();
            this.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray);
        } catch (e : haxe.Exception) {
            this.logUtil_InputAutomationGenericModuleServiceFactory.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    public static function getInstance() : InputAutomationGenericModuleServiceFactory {
        return InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory;
    }

}

