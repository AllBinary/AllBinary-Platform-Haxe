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
package org.allbinary.logic.communication.smtp.configuration.user.event;

import jre.util.HashMap;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class UserEmailEventConfiguration implements UserEmailEventConfigurationInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var name : String = null;
    private var eventListenerClassPath : String = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(UserEmailEventConfiguration);
        if (args.length == 0) {
            this._newUserEmailEventConfiguration0();
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newUserEmailEventConfiguration1(hashMap);
        }
    }

    private function _newUserEmailEventConfiguration0() : Void {
        this.setName(StringUtil.getInstance().EMPTY_STRING);
        this.setEventListenerClassPath(StringUtil.getInstance().EMPTY_STRING);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            this.logUtil.putF("New", this, " Constructor");
        }
    }

    private function _newUserEmailEventConfiguration1(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.setName((cast hashMap.get(UserEmailEventConfigurationData.NAME) : String));
        this.setEventListenerClassPath((cast hashMap.get(UserEmailEventConfigurationData.LISTENER_CLASSPATH) : String));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            this.logUtil.putF("Log: " + this.log(), this, " Constructor");
        }
    }

    public function getName() : String {
        return this.name;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

    public function getEventListenerClassPath() : String {
        return this.eventListenerClassPath;
    }

    public function setEventListenerClassPath(eventListenerClassPath : String) : Void {
        this.eventListenerClassPath = eventListenerClassPath;
    }

    public function log() : String {
        return "\nUser Email Event Log Info:" + "\nName: " + this.getName() + "\nEventListenerClassPath: " + this.getEventListenerClassPath();
    }

}

