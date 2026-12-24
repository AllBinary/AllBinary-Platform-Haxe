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
package org.allbinary.input.automation.configuration;

import jre.io.File;
import jre.io.FileInputStream;
import jre.util.List;
//import javax.xml.bind.JAXBContext;
//import javax.xml.bind.JAXBElement;
//import javax.xml.bind.Unmarshaller;
//import javax.xml.transform.stream.StreamSource;
import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputAutomationConfigurationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new InputAutomationConfigurationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : InputAutomationConfigurationFactory;
    private static function get_instance() : InputAutomationConfigurationFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : InputAutomationConfigurationFactory
    #else
    private static final instance : InputAutomationConfigurationFactory = new InputAutomationConfigurationFactory()
    #end
    ;
    public static function getInstance() : InputAutomationConfigurationFactory {
        return InputAutomationConfigurationFactory.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    public var inputAutomationConfiguration : InputAutomationConfiguration = null;
    public function new() {
    }

    // throws Exception
    public function init(abeClientInformation : AbeClientInformationInterface) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final INPUT_AUTOMATION_CONFIGURATION : String = "InputAutomationConfiguration";
        final file : File = InputAutomationConfiguration.getFile();
        if (file.isFile()) {
            logUtil.putF("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            final jaxbContext : JAXBContext = JAXBContext.newInstance(InputAutomationConfiguration);
            final unmarshaller : Unmarshaller = jaxbContext.createUnmarshaller();
            final root : JAXBElement<InputAutomationConfiguration> = unmarshaller.unmarshal(new StreamSource(new FileInputStream(file)), InputAutomationConfiguration);
            this.inputAutomationConfiguration = (cast root.getValue() : InputAutomationConfiguration);
            final inputAutomationModuleConfigurationList : List<InputAutomationModuleConfiguration> = this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            logUtil.putF("isInstalled: " + this.inputAutomationConfiguration.isInstalled() + " inputAutomationModuleConfigurationList: " + inputAutomationModuleConfigurationList, INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            if (inputAutomationModuleConfigurationList != null) {
                final size : Int = inputAutomationModuleConfigurationList.size();
                var inputAutomationModuleConfiguration : InputAutomationModuleConfiguration = null;
                for (index in 0...size) {
                    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get(index);
                    inputAutomationModuleConfiguration.init_AbeClientInformationInterface(abeClientInformation);
                }
            }
            logUtil.putF("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
        } else {
            logUtil.putF("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            this.inputAutomationConfiguration = new InputAutomationConfiguration();
        }
    }

}

