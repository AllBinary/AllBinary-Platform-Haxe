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
package org.allbinary.business.time.modified;

import org.allbinary.business.entry.EntryData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class TimeLastModifiedView implements DomNodeInterface {
    private var timeLastModified : TimeLastModified = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TimeLastModifiedView);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TimeLastModified" : (args[0] == null || Std.isOfType(args[0], TimeLastModified)))) {
            final timeLastModified : TimeLastModified = args[0];
            this._newTimeLastModifiedView0(timeLastModified);
        }
        else if (args.length == 1) {
            final node : Node = args[0];
            this._newTimeLastModifiedView1(node);
        }
    }

    private function _newTimeLastModifiedView0(timeLastModified : TimeLastModified) : Void {
        this.setTimeLastModified(timeLastModified);
    }

    private function _newTimeLastModifiedView1(node : Node) : Void {
        this.setTimeLastModified(new TimeLastModified(DomNodeHelper.getTextNodeValue(node)));
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, Std.string(this.getTimeLastModified()));
    }

    public function getTimeLastModified() : TimeLastModified {
        return this.timeLastModified;
    }

    public function setTimeLastModified(timeLastModified : TimeLastModified) : Void {
        this.timeLastModified = timeLastModified;
    }

}

