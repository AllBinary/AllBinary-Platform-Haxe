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
package org.allbinary.business.category;

import jre.util.HashMap;
import org.allbinary.logic.io.path.AbPath;
import org.w3c.dom.Node;

interface CategoryFactoryInterface {
    function getRootInstance(...args : Dynamic) : Dynamic;

    function getRootInstance_() : CategoryInterface;

    function getRootInstance_AbPath(categoryPath : AbPath) : CategoryInterface;

    function getRootInstanceFromNode(node : Node) : CategoryInterface;

    function getInstanceFor(...args : Dynamic) : Dynamic;

    function getInstanceFor_CategoryInterface_CategoryInterface_String(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, name : String) : CategoryInterface;

    function getInstanceFor_CategoryInterface_CategoryInterface_Node(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, node : Node) : CategoryInterface;

    function getInstanceFor_CategoryInterface_CategoryInterface_HashMap(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : CategoryInterface;

}

