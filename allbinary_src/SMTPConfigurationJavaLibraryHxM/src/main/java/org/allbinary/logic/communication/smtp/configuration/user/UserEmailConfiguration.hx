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
package org.allbinary.logic.communication.smtp.configuration.user;

import jre.util.HashMap;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration;
import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class UserEmailConfiguration implements UserEmailConfigurationInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var userEmailEventsConfigurationInterface : UserEmailEventsConfigurationInterface = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(UserEmailConfiguration);
        if (args.length == 0) {
            this._newUserEmailConfiguration0();
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newUserEmailConfiguration1(hashMap);
        }
    }

    private function _newUserEmailConfiguration0() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface(new UserEmailEventsConfiguration());
    }

    private function _newUserEmailConfiguration1(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface(new UserEmailEventsConfiguration(hashMap));
    }

    public function getUserEmailEventsConfigurationInterface() : UserEmailEventsConfigurationInterface {
        return this.userEmailEventsConfigurationInterface;
    }

    public function setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationInterface : UserEmailEventsConfigurationInterface) : Void {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
    }

}

