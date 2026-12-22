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
package org.allbinary.logic.communication.smtp.configuration.server;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.TableMappingInterface;
import org.allbinary.logic.StdUtil;

class EmailServerConfigurationMapping implements TableMappingInterface {
    private var emailServerConfigurationInterface : EmailServerConfigurationInterface;
    public function new(emailServerConfigurationInterface : EmailServerConfigurationInterface) {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(EmailServerConfigurationData.SERVER, this.emailServerConfigurationInterface.getSmtpServer());
        hashMap.put(EmailServerConfigurationData.ACCOUNT, this.emailServerConfigurationInterface.getAccountName());
        hashMap.put(EmailServerConfigurationData.PASSWORD, this.emailServerConfigurationInterface.getPassword());
        return hashMap;
    }

    // throws Exception
    public function getKey() : Any {
        return EmailServerConfigurationData.NAME;
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    // throws Exception
    public function toVector_() : BasicArrayList {
        var vector : BasicArrayList = new BasicArrayListD();
        vector.add(this.emailServerConfigurationInterface.getSmtpServer());
        return vector;
    }

}

