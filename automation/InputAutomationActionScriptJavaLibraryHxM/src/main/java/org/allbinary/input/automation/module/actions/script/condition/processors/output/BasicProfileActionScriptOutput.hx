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
package org.allbinary.input.automation.module.actions.script.condition.processors.output;

import org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class BasicProfileActionScriptOutput extends BasicProfileActionScriptProcessor implements ProfileActionScriptOutputInterface {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(BasicProfileActionScriptOutput);
        if (args.length == 2) {
            final label : String = args[0];
            final node : Node = args[1];
            super(label, node);
            this._newBasicProfileActionScriptOutput0(label, node);
        }
        else if (args.length == 1) {
            final label : String = args[0];
            super(label);
            this._newBasicProfileActionScriptOutput1(label);
        }
    }

    private function _newBasicProfileActionScriptOutput0(label : String, node : Node) : Void {
    }

    private function _newBasicProfileActionScriptOutput1(label : String) : Void {
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(GenericProfileActionScriptOutputData.NAME);
        return node;
    }

}

