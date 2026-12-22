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
package org.allbinary.business.context.configuration;

import jre.util.HashMap;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration;
import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface;
import org.allbinary.string.CommonStrings;

class ContextConfiguration implements ContextConfigurationInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var emailServerConfigurationInterface : EmailServerConfigurationInterface = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ContextConfiguration);
        if (args.length == 0) {
            this._newContextConfiguration0();
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newContextConfiguration1(hashMap);
        }
    }

    private function _newContextConfiguration0() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration");
        this.setEmailServerConfigurationInterface((cast new EmailServerConfiguration() : EmailServerConfigurationInterface));
    }

    private function _newContextConfiguration1(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration(HashMap)");
        this.setEmailServerConfigurationInterface((cast new EmailServerConfiguration(hashMap) : EmailServerConfigurationInterface));
    }

    public function getEmailServerConfigurationInterface() : EmailServerConfigurationInterface {
        return this.emailServerConfigurationInterface;
    }

    public function setEmailServerConfigurationInterface(emailServerConfigurationInterface : EmailServerConfigurationInterface) : Void {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
    }

}

