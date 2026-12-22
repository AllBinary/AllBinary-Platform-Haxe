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
package org.allbinary.input.automation.actions.script.condition.processors;

import org.allbinary.data.tree.dom.DomSearchHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class BasicProfileActionScriptProcessorNode {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(BasicProfileActionScriptProcessorNode);
        if (args.length == 1) {
            final node : Node = args[0];
            this._newBasicProfileActionScriptProcessorNode0(node);
        }
        else if (args.length == 0) {
            this._newBasicProfileActionScriptProcessorNode1();
        }
    }

    private function _newBasicProfileActionScriptProcessorNode0(node : Node) : Void {
        var actionNode : Node = DomSearchHelper.getNode(GenericProfileActionScriptProcessorData.NAME, node.getChildNodes());
    }

    private function _newBasicProfileActionScriptProcessorNode1() : Void {
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(GenericProfileActionScriptProcessorData.NAME);
        return node;
    }

}

