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
package org.allbinary.data.tables.advertisement.areas;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.advertisement.area.AdvertisementAreaInterface;
import org.allbinary.data.tables.BasicDataTableInterface;

interface AdvertisementAreasEntityInterface extends BasicDataTableInterface {
    function get(...args : Dynamic) : Dynamic;

    // throws Exception
    function get_String(storeName : String) : BasicArrayList;

    // throws Exception
    function get_String_String(storeName : String, advertisementAreaName : String) : AdvertisementAreaInterface;

    function delete(value : String) : Void;

    function insert(...args : Dynamic) : Dynamic;

    function insert_BasicArrayList(values : BasicArrayList) : Void;

    function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void;

}

