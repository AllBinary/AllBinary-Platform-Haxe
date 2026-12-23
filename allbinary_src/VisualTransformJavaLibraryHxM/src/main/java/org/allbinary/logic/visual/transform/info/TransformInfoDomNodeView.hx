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
package org.allbinary.logic.visual.transform.info;

import org.allbinary.data.tree.dom.DomNodeInterface;
import org.w3c.dom.Attr;
import org.w3c.dom.Document;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;

class TransformInfoDomNodeView extends TransformInfoDomNode implements DomNodeInterface {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformInfoDomNodeView);
        if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "String" : (args[1] == null || Std.isOfType(args[1], String)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final mapping : String = args[1];
            super(transformInfoInterface, mapping);
            this._newTransformInfoDomNodeView0(transformInfoInterface, mapping);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            super(transformInfoInterface);
            this._newTransformInfoDomNodeView1(transformInfoInterface);
        }
        else if (args.length == 2) {
            final name : String = args[0];
            final mappedName : String = args[1];
            super(name, mappedName);
            this._newTransformInfoDomNodeView2(name, mappedName);
        }
        else if (args.length == 1) {
            final name : String = args[0];
            super(name, null);
            this._newTransformInfoDomNodeView3(name);
        }
    }

    private function _newTransformInfoDomNodeView0(transformInfoInterface : TransformInfoInterface, mapping : String) : Void {
    }

    private function _newTransformInfoDomNodeView1(transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newTransformInfoDomNodeView2(name : String, mappedName : String) : Void {
    }

    private function _newTransformInfoDomNodeView3(name : String) : Void {
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var transformInfoData : TransformInfoData = TransformInfoData.getInstance();
        var subViewNode : Node = document.createElement(transformInfoData.NAME);
        var viewNameAttr : Attr = document.createAttribute(transformInfoData.NAME);
        viewNameAttr.setValue(this.getTransformInfoInterface().getName());
        var componentNodeAttributes : NamedNodeMap = subViewNode.getAttributes();
        componentNodeAttributes.setNamedItem(viewNameAttr);
        if (this.getMappedName() != null) {
            var mappedNameAttr : Attr = document.createAttribute(transformInfoData.MAPPED);
            mappedNameAttr.setValue(this.getMappedName());
            componentNodeAttributes.setNamedItem(mappedNameAttr);
        }
        return subViewNode;
    }

}

