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
package org.allbinary.data.tables.context.module.storefronts;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.data.tables.BasicDataTableInterface;

interface StoreFrontsEntityInterface extends BasicDataTableInterface {
    // throws Exception
    function getStoreFrontInterface(name : String) : StoreFrontInterface;

    function getStoreFrontNames() : BasicArrayList;

    function delete(value : String) : Void;

    function insert(...args : Dynamic) : Dynamic;

    function insert_BasicArrayList(values : BasicArrayList) : Void;

    function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void;

}

