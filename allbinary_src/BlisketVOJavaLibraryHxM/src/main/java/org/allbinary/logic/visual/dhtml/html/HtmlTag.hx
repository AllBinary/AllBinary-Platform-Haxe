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
package org.allbinary.logic.visual.dhtml.html;

import jre.util.HashMap;
import org.allbinary.logic.StdUtil;

class HtmlTag {
    public var otherAttributes : HashMap<Dynamic, Dynamic>;
    public function new() {
        this.otherAttributes = StdUtil.getInstance().createHashMap();
    }

    public function addAttribute(key : String, value : String) : Void {
        this.otherAttributes.put(key, value);
    }

}

