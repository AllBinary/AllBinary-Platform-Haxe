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
package org.allbinary.business.time.created;

import org.allbinary.business.entry.EntryData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class TimeCreatedView implements DomNodeInterface {
    private var timeCreated : TimeCreated = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TimeCreatedView);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TimeCreated" : (args[0] == null || Std.isOfType(args[0], TimeCreated)))) {
            final timeCreated : TimeCreated = args[0];
            this._newTimeCreatedView0(timeCreated);
        }
        else if (args.length == 1) {
            final node : Node = args[0];
            this._newTimeCreatedView1(node);
        }
    }

    private function _newTimeCreatedView0(timeCreated : TimeCreated) : Void {
        this.setTimeCreated(timeCreated);
    }

    private function _newTimeCreatedView1(node : Node) : Void {
        this.setTimeCreated(new TimeCreated(DomNodeHelper.getTextNodeValue(node)));
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, Std.string(this.getTimeCreated()));
    }

    public function getTimeCreated() : TimeCreated {
        return this.timeCreated;
    }

    public function setTimeCreated(timeCreated : TimeCreated) : Void {
        this.timeCreated = timeCreated;
    }

}

