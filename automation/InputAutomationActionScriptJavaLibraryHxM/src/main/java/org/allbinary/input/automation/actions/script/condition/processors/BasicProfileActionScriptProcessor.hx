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

//import java.awt.event.ActionEvent;
import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory;
import org.allbinary.input.automation.actions.script.ProfileActionScriptItem;
import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class BasicProfileActionScriptProcessor extends ProfileActionScriptItem implements ProfileActionScriptProcessorInterface {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(BasicProfileActionScriptProcessor);
        if (args.length == 2) {
            final label : String = args[0];
            final node : Node = args[1];
            super(label, node);
            this._newBasicProfileActionScriptProcessor0(label, node);
        }
        else if (args.length == 1) {
            final label : String = args[0];
            super(label);
            this._newBasicProfileActionScriptProcessor1(label);
        }
    }

    private function _newBasicProfileActionScriptProcessor0(label : String, node : Node) : Void {
    }

    private function _newBasicProfileActionScriptProcessor1(label : String) : Void {
    }

    public override function actionPerformed(actionEvent : ActionEvent) : Void {
        super.actionPerformed(actionEvent);
        if (jre.lang.JavaObject.compareTo(actionEvent.getActionCommand(), org.allbinary.input.automation.actions.script.ProfileActionScriptItem.DELETE) == 0) {
            if (Std.isOfType(this.getParent(), ProfileActionScriptConditionInterface)) {
                var profileActionScriptConditionInterface : ProfileActionScriptConditionInterface = (cast this.getParent() : ProfileActionScriptConditionInterface);
                profileActionScriptConditionInterface.removeProcessor((cast this : ProfileActionScriptProcessorInterface));
                JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree();
            }
        }
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(GenericProfileActionScriptProcessorData.NAME);
        return node;
    }

}

