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
package org.allbinary.data.tables;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;

interface TableMappingInterface {
    // throws Exception
    function getKey() : Any;

    function toVector(...args : Dynamic) : Dynamic;

    // throws Exception
    function toVector_() : BasicArrayList;

    function toHashMap(...args : Dynamic) : Dynamic;

    // throws Exception
    function toHashMap_() : HashMap<Dynamic, Dynamic>;

}

