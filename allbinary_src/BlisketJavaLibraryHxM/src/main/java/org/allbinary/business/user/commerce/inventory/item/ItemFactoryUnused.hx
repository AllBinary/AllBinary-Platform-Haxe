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
package org.allbinary.business.user.commerce.inventory.item;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.user.commerce.money.MoneyException;
import org.allbinary.data.tables.TableMappingInterface;
import org.allbinary.logic.communication.http.request.RequestParams;

class ItemFactoryUnused {
    public function new() {
    }

    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], HashMap))) {
            return ItemFactoryUnused.getInstance_HashMap(args[0]);
        }
        if (args.length == 1) {
            return ItemFactoryUnused.getInstance_HttpServletRequest(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws MoneyException
    public static function getInstance_HashMap(hashMap : HashMap<Dynamic, Dynamic>) : TableMappingInterface {
        return (cast new Item(hashMap) : TableMappingInterface);
    }

    // throws Exception, MoneyException
    public static function getInstance_HttpServletRequest(request : HttpServletRequest) : TableMappingInterface {
        return (cast new Item(new RequestParams(request).toHashMap()) : TableMappingInterface);
    }

}

