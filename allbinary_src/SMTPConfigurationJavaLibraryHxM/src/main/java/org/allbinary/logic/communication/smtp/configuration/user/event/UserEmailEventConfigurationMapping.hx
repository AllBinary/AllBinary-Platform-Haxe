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
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.TableMappingInterface;
import org.allbinary.logic.StdUtil;

class UserEmailEventConfigurationMapping implements TableMappingInterface {
    private var userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface;
    public function new(userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface) {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(UserEmailEventConfigurationData.NAME, this.userEmailEventConfigurationInterface.getName());
        hashMap.put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, this.userEmailEventConfigurationInterface.getEventListenerClassPath());
        return hashMap;
    }

    // throws Exception
    public function getKey() : Any {
        return UserEmailEventConfigurationData.NAME;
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
        vector.add(this.userEmailEventConfigurationInterface.getName());
        vector.add(this.userEmailEventConfigurationInterface.getEventListenerClassPath());
        return vector;
    }

}

