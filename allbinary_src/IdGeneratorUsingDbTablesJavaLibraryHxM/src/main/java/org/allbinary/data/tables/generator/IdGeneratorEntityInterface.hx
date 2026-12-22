/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
package org.allbinary.data.tables.generator;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.BasicDataTableInterface;

interface IdGeneratorEntityInterface extends BasicDataTableInterface {
    // throws Exception
    function get(name : String) : Null<haxe.Int64>;

    function deleteWhere(...args : Dynamic) : Dynamic;

    function deleteWhere_String_String(key : String, value : String) : Void;

    function insert(...args : Dynamic) : Dynamic;

    function insert_BasicArrayList(values : BasicArrayList) : Void;

    function update(...args : Dynamic) : Dynamic;

    function update_HashMap(updatedValues : HashMap<Dynamic, Dynamic>) : Void;

}

